package com.example.springbootapp.dto.resp;

import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import io.swagger.v3.oas.annotations.media.Schema;

import java.util.List;

@Schema(description = "分页返回体")
public class PageResp<T> {

    @Schema(description = "数据列表")
    private List<T> list;

    @Schema(description = "总记录数")
    private long total;

    @Schema(description = "当前页码")
    private long page;

    @Schema(description = "每页条数")
    private long size;

    public static <T> PageResp<T> of(Page<T> page) {
        PageResp<T> resp = new PageResp<>();
        resp.list = page.getRecords();
        resp.total = page.getTotal();
        resp.page = page.getCurrent();
        resp.size = page.getSize();
        return resp;
    }

    public List<T> getList() { return list; }
    public void setList(List<T> list) { this.list = list; }
    public long getTotal() { return total; }
    public void setTotal(long total) { this.total = total; }
    public long getPage() { return page; }
    public void setPage(long page) { this.page = page; }
    public long getSize() { return size; }
    public void setSize(long size) { this.size = size; }
}