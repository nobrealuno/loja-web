package br.edu.ifto.web.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import br.edu.ifto.web.model.Produto;

public class ProdutoDAO {

    public List<Produto> listarTodos() throws SQLException {

        List<Produto> produtos = new ArrayList<>();

        String sql = "SELECT id, nome, descricao, preco FROM produtos ORDER BY id";

        try (Connection conexao = ConnectionFactory.abrir();
             PreparedStatement stmt = conexao.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {

            while (rs.next()) {
                produtos.add(mapearProduto(rs));
            }
        }

        return produtos;
    }

    public Produto buscarPorId(Long id) throws SQLException {

        String sql = "SELECT id, nome, descricao, preco FROM produtos WHERE id = ?";

        try (Connection conexao = ConnectionFactory.abrir();
             PreparedStatement stmt = conexao.prepareStatement(sql)) {

            stmt.setLong(1, id);

            try (ResultSet rs = stmt.executeQuery()) {

                if (rs.next()) {
                    return mapearProduto(rs);
                }
            }
        }

        return null;
    }

    private Produto mapearProduto(ResultSet rs) throws SQLException {

        return new Produto(
            rs.getLong("id"),
            rs.getString("nome"),
            rs.getString("descricao"),
            rs.getBigDecimal("preco")
        );
    }
}