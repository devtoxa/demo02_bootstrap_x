package com.example.demo01.mapper;

import com.example.demo01.dto.CommentDTO;
import org.apache.ibatis.annotations.*;

import java.util.List;

@Mapper
public interface CommentMapper {
	@Insert("insert into commentboard(userid,content,bnum) values(#{userid},#{content}, #{bnum} )")
	void insert(CommentDTO comment);

	@Update("update board set replyCnt= replyCnt + #{amount} where num =#{bnum}")
	void replyCnt(@Param("bnum") int bnum, @Param("amount") int amount);

	@Select("select * from commentboard where bnum = #{bnum}")
	List<CommentDTO> selectAll(int bnum);

	@Select("select count(*) from commentboard where bnum = #{bnum}")
	int commentCount(int bnum);

	@Delete("delete from commentboard where cnum = #{cnum}")
	void commentDelete(int cnum);

	@Select("select * from commentboard where cnum = #{cnum}")
	CommentDTO read(int cnum);

}
