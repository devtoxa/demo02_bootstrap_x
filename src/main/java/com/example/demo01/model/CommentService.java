package com.example.demo01.model;

import com.example.demo01.dto.CommentDTO;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
@RequiredArgsConstructor
public class CommentService {
    private final CommentRepository commentRepository;
    private final BoardRepository boardRepository;

    @Transactional
    public void insert(CommentDTO comment) {
        boardRepository.dao_replyCnt(comment.getBnum(), 1);
        commentRepository.dao_insert(comment);
    }

    public List<CommentDTO> selectAll(int bnum) {

        return commentRepository.dao_selectAll(bnum);
    }

    public int commentCount(int bnum) {

        return commentRepository.dao_commentCount(bnum);
    }

    @Transactional
    public void commentDelete(int cnum) {
        CommentDTO commentDTO = commentRepository.dao_read(cnum);
        boardRepository.dao_replyCnt(commentDTO.getBnum(), -1);
        commentRepository.dao_commentDelete(cnum);

    }

    public CommentDTO read(int cnum) {
        return commentRepository.dao_read(cnum);
    }

}
