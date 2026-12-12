module Finance
  class Audit
    def log(line)
      Rails.logger.info("[audit] #{line}")
      line
    end
  end
end
