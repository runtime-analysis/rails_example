# Recording is opt-in per process. Set RUNTIME_ANALYSIS_ENABLED=1 to record every app method into
# RUNTIME_ANALYSIS_OUTPUT (default tmp/runtime_analysis). This runs before app code loads, which is
# required: the gem wraps methods as they are defined and never rescans existing ones.
if ENV["RUNTIME_ANALYSIS_ENABLED"]
  RuntimeAnalysis.configure do |c|
    c.included = %w[app lib]
    c.recording_dir = ENV.fetch("RUNTIME_ANALYSIS_OUTPUT", "tmp/runtime_analysis")
    c.tier = Integer(ENV.fetch("RUNTIME_ANALYSIS_TIER", "4"))
    c.label = ENV["RUNTIME_ANALYSIS_LABEL"]
  end
  RuntimeAnalysis.start!
  at_exit { RuntimeAnalysis.finish! }
end
