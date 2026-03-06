require "test_helper"

class BooksControllerTest < ActionDispatch::IntegrationTest
  setup do
    @book = books(:one)
  end

  test "should reserve a book" do
    post reserve_book_url(@book), params: { id: @book.id, email: "dev@dev.com" }, as: :json
    assert_response :success
  end

  test "should not reserve a book" do
    Reservation.create(book: @book, email: "dev@dev.com", status: "reserved")
    post reserve_book_url(@book), params: { id: @book.id, email: "dev@dev.com" }, as: :json
    assert_not_respond_to "message", :success
  end

  test "should get index" do
    get books_url, as: :json
    assert_response :success
  end

  test "should create book" do
    assert_difference("Book.count") do
      post books_url, params: { book: { title: @book.title } }, as: :json
    end

    assert_response :created
  end

  test "should show book" do
    get book_url(@book), as: :json
    assert_response :success
  end

  test "should update book" do
    patch book_url(@book), params: { book: { title: @book.title } }, as: :json
    assert_response :success
  end

  test "should destroy book" do
    assert_difference("Book.count", -1) do
      delete book_url(@book), as: :json
    end

    assert_response :no_content
  end
end
