package com.blog.model;

public class Comment {

    private int commentId;
    private String writeComment;
    private String userName;

    public Comment() {
        super();
    }

    public Comment(int commentId, String writeComment) {
        super();
        this.commentId = commentId;
        this.writeComment = writeComment;
    }

    public Comment(int commentId, String writeComment, String userName) {
        super();
        this.commentId = commentId;
        this.writeComment = writeComment;
        this.userName = userName;
    }


    public int getCommentId() {
        return commentId;
    }

    public void setCommentId(int commentId) {
        this.commentId = commentId;
    }

    public String getWriteComment() {
        return writeComment;
    }

    public void setWriteComment(String writeComment) {
        this.writeComment = writeComment;
    }

    public String getUserName() {
        return userName;
    }

    public void setUserName(String userName) {
        this.userName = userName;
    }

    @Override
    public String toString() {
        return "Comment [commentId=" + commentId + ", writeComment=" + writeComment + ", userName=" + userName + "]";
    }
}
