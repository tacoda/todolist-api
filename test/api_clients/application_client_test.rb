require "test_helper"

class ApplicationClientTest < ActiveSupport::TestCase
  setup do
    @client = ApplicationClient.new(token: "test")
  end

  test "token" do
    assert_equal "test", @client.token
  end

  test "authorization header" do
    stub_request(:get, "https://example.com/").with(headers: { "Authorization" => "Bearer test"})
    result = @client.send(:get, "/")
    assert_requested :get, "https://example.com/", headers: { "Authorization" => "Bearer test" }
  end

  test "get" do
    stub_request(:get, "https://example.com/")
    result = @client.send(:get, "/")
    assert_requested :get, "https://example.com/"
  end

  test "get with query params" do
    stub_request(:get, "https://example.com/").with(query: { "foo" => "bar" })
    result = @client.send(:get, "/", query: { foo: :bar })
    assert_requested :get, "https://example.com/", query: { "foo" => "bar" }
  end

  test "post" do
    stub_request(:post, "https://example.com/todos").with(body: { "foo" => { "bar" => "baz" } })
    result = @client.send(:post, "/todos", body: { foo: { bar: :baz } })
    assert_requested :post, "https://example.com/todos", body: { "foo" => { "bar" => "baz" } }
  end

  test "put" do
    stub_request(:put, "https://example.com/todos/1").with(body: { "foo" => { "bar" => "baz" } })
    result = @client.send(:put, "/todos/1", body: { foo: { bar: :baz } })
    assert_requested :put, "https://example.com/todos/1", body: { "foo" => { "bar" => "baz" } }
  end

  test "patch" do
    stub_request(:patch, "https://example.com/todos/1").with(body: { "foo" => { "bar" => "baz" } })
    result = @client.send(:patch, "/todos/1", body: { foo: { bar: :baz } })
    assert_requested :patch, "https://example.com/todos/1", body: { "foo" => { "bar" => "baz" } }
  end

  test "delete" do
    stub_request(:delete, "https://example.com/todos/1")
    result = @client.send(:delete, "/todos/1")
    assert_requested :delete, "https://example.com/todos/1"
  end

  test "500" do
    stub_request(:get, "https://example.com/").to_return(status: 500)
    assert_raises ApplicationClient::Error do
      @client.send(:get, "/")
    end
  end
end
