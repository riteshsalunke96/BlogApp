package com.blog.model;

import java.util.List;

public class Blog {

    private int blogId;
    private String title;
    private String content;
    private String userName;
    private List<Comment> comments;

    // Default constructor
    public Blog() {
    }

    // Constructor without comments (for DAO use)
    public Blog(int blogId, String title, String content, String userName) {
        this.blogId = blogId;
        this.title = title;
        this.content = content;
        this.userName = userName;
    }

    // Constructor with comments
    public Blog(int blogId, String title, String content, String userName, List<Comment> comments) {
        this.blogId = blogId;
        this.title = title;
        this.content = content;
        this.userName = userName;
        this.comments = comments;
    }

    // Getters and setters
    public int getBlogId() {
        return blogId;
    }

    public void setBlogId(int blogId) {
        this.blogId = blogId;
    }

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public String getContent() {
        return content;
    }

    public void setContent(String content) {
        this.content = content;
    }

    public String getUserName() {
        return userName;
    }

    public void setUserName(String userName) {
        this.userName = userName;
    }

    public List<Comment> getComments() {
        return comments;
    }

    public void setComments(List<Comment> comments) {
        this.comments = comments;
    }

    @Override
    public String toString() {
        return "Blog [blogId=" + blogId + ", title=" + title + ", content=" + content + ", userName=" + userName
                + ", comments=" + comments + "]";
    }
}
