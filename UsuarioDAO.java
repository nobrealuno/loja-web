package br.edu.ifto.web.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import br.edu.ifto.web.model.Usuario;

public class UsuarioDAO {

    public Usuario autenticar(String email, String senha)
            throws SQLException {

        String sql = """
            SELECT id, nome, email
            FROM usuarios
            WHERE email = ?
            AND senha = crypt(?, senha)
            """;

        try (Connection conexao = ConnectionFactory.abrir();
             PreparedStatement stmt = conexao.prepareStatement(sql)) {

            stmt.setString(1, email);
            stmt.setString(2, senha);

            try (ResultSet rs = stmt.executeQuery()) {

                if (rs.next()) {
                    return new Usuario(
                        rs.getLong("id"),
                        rs.getString("nome"),
                        rs.getString("email")
                    );
                }
            }
        }

        return null;
    }
}