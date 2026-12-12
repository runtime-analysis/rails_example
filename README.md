# The runtime_analysis example app

A small Rails app with smells and bugs planted on purpose. The output quoted at
[www.runtimeanalyz.ing](https://www.runtimeanalyz.ing) and in the
[recorder gem's README](https://github.com/runtime-analysis/runtime_analysis) was printed by `ra`
reading a recording of this app, and you can make the same recording here.

## Record it

You need the Ruby in `.ruby-version`, a C compiler and `make`.

```sh
bundle install                                             # the app's gems, runtime_analysis among them
curl -fsSL https://www.runtimeanalyz.ing/install.sh | sh   # the ra binary
ra login                                                   # a free account
bin/record                                                 # the specs, then bin/traffic, into tmp/runtime_analysis
```

`bin/record` runs the spec suite and then `bin/traffic`, which sends requests and jobs through the
app in the same process, with no server and no network. The recorder is configured in
`config/initializers/runtime_analysis.rb`, and `spec/spec_helper.rb` requires
`runtime_analysis/rspec`.

## The free tools

One line from each:

```text
$ ra where_nil_comes_from Curriculum#next_after
  1 of 1 unwound with NoMethodError in Scheduler#advance (app/models/scheduler.rb:13)
$ ra verify_mock spec/models/enrollment_spec.rb
  the real one returns an Array whose elements receive #unlocked?, #title
$ ra what_calls Finance::Accounts#debit
  Transfer#call                  app/services/transfer.rb:9           5  via public_send
$ ra what_it_receives Report#summary_line
    classes   Book 65 · RSpec::Mocks::InstanceVerifyingDouble 1
$ ra who_actually_answered app/billing/billing/checkout.rb:15
never answered here    Mailer::Legacy, SlackNotifier, SmsNotifier
```

`bin/verify` asks `ra` each of these and fails unless the answer holds the line. The commands and
lines are in `verify.yml`.

## What CI does

On each push, each pull request and once a week, `.github/workflows/ci.yml` starts from a clean
Ubuntu runner, installs the gem from rubygems and `ra` from the installer, runs `bin/record` and
then `bin/verify`. A pull request from a fork is given no licence, so there it stops after
recording.

## Where changes are made

This repository is cut from a private one at each release of the gem, as a single commit. Open an
issue here for anything wrong with the app, and at
[runtime_analysis](https://github.com/runtime-analysis/runtime_analysis/issues) for the recorder.

## License

MIT, so copy from it freely: see [LICENSE.txt](LICENSE.txt). The recorder gem it uses has its own
licence.
