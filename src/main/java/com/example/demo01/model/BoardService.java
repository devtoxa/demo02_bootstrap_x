package com.example.demo01.model;

import com.example.demo01.dto.BoardDTO;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.HashMap;
import java.util.List;


@Service
public class BoardService {
    @Autowired
    BoardRepository dao;

    // 추가
    public void insert(BoardDTO board) {

        dao.dao_insert(board);
    }
    public List<BoardDTO> list(HashMap<String, Object> hm) {
        return dao.dao_list(hm);
    }
    @Transactional
    public BoardDTO view(int num) {
        dao.dao_hit(num);
        return dao.dao_view(num);
    }

    public void delete(int num) {
        dao.dao_delete(num);
    }

    public void update(BoardDTO board) {
        dao.dao_update(board);

    }

    public int count() {
        return dao.dao_count();
    }
    public void hit(int num) {
        dao.dao_hit(num);
    }
    public int searchCount(HashMap<String, Object> hm) {
        return dao.dao_searchCount(hm);
    }
}
