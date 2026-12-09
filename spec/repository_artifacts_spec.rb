require "spec_helper"
require "open3"

RSpec.describe "Repository artifacts" do
  let(:tracked_files) do
    output, status = Open3.capture2("git", "ls-files", "-z",
                                  chdir: File.expand_path("..", __dir__))
    expect(status.success?).to be true
    output.split("\0")
  end

  it "does not track generated coverage reports or assets" do
    expect(tracked_files.grep(%r{\Acoverage/})).to be_empty
  end

  it "does not track the local bundle lockfile" do
    expect(tracked_files).not_to include("Gemfile.lock")
  end

  it "does not track generated log output" do
    expect(tracked_files).not_to include("log.err.html")
  end
end
