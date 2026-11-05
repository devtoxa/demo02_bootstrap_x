package com.example.demo01.mapper;

import com.example.demo01.dto.BoardDTO;
import org.apache.ibatis.annotations.*;

import java.util.HashMap;
import java.util.List;

@Mapper
public interface BoardMapper {

    @Insert("insert into board(title, writer, content) values( #{title}, #{writer}, #{content} )")
    public void insert(BoardDTO board);


    @Select("select * from board where num=#{num}")
    public BoardDTO view(int num);

    @Select("select count(*) from board")
    int count();

    @Delete("delete from board where num = #{num}")
    void delete(int num);

    @Update("update board set title=#{title}, content=#{content} where num = #{num}")
    void update(BoardDTO board);

    @Update("update board set replyCnt= replyCnt + #{amount} where num = #{bnum}")
    void replyCnt(@Param("bnum") int bnum, @Param("amount") int amount);

    int searchCount(HashMap<String, Object> hm);

    List<BoardDTO> list(HashMap<String, Object> hm);

    @Update("update board set hitcount = hitcount + 1  where num = #{num}")
    void hit(int num);
}