package com.user;

import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.security.KeyPair;
import java.security.PrivateKey;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.util.Base64;
import javax.crypto.SecretKey;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;

import com.Database.Dbase;
import com.encr.AESEncr;
import com.encr.RSAEncr;

@WebServlet("/FileUpload")
@MultipartConfig
public class FileUpload extends HttpServlet {
    private static final long serialVersionUID = 1L;

    public FileUpload() {
        super();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.getWriter().append("Served at: ").append(request.getContextPath());
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Get the file part from the request
        Part filePart = request.getPart("fileUpload");
        String userFileName = request.getParameter("fileName"); // Get the manually entered file name

        if (filePart == null || userFileName == null || userFileName.isEmpty()) {
            response.getWriter().write("File or file name is missing.");
            return;
        }

        String fileName = getFileName(filePart);
        InputStream fileContent = filePart.getInputStream();
        
        
        BufferedReader reader = new BufferedReader(new InputStreamReader(fileContent));
        StringBuilder stringBuilder = new StringBuilder();
        String line;
        
        // Read line by line and append to StringBuilder
        while ((line = reader.readLine()) != null) {
            stringBuilder.append(line).append("\n");  // Optionally, you can customize the line separator
        }

        
        String data=stringBuilder.toString();
        // Convert InputStream to byte array
        //byte[] fileContentBytes = fileContent.readAllBytes();

        try {
            // Perform AES Encryption on the file content (byte array)
            SecretKey aesKey = AESEncr.generateAESKey();
            
            String encdata=AESEncr.encrypt(data, aesKey);
            String aeskey1=RandomKeys.main();
           // byte[] encryptedData = AESEncr.encryptWithAES(fileContentBytes, aesKey);  // Encrypt file content using AES

            // Perform RSA Encryption on AES key
            KeyPair rsaKeys = RSAEncr.generateRSAKeyPair();
            String encryptedAESKey = RSAEncr.encryptWithRSA(aesKey, rsaKeys.getPublic());

            // Store the encrypted data and keys in the database
            storeFileDataInDatabase(userFileName, data, encdata, encryptedAESKey, rsaKeys.getPrivate(), aesKey,aeskey1);

            response.getWriter().write("File uploaded and encrypted successfully!");

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().write("An error occurred during file upload.");
        }
    }

    private String getFileName(Part part) {
        String contentDisposition = part.getHeader("content-disposition");
        for (String cd : contentDisposition.split(";")) {
            if (cd.trim().startsWith("filename")) {
                return cd.substring(cd.indexOf('=') + 2, cd.length() - 1).replace("\"", "");
            }
        }
        return null;
    }
    

    // Store file data and keys in MySQL database
    private void storeFileDataInDatabase(String fileName,String odata,String encryptedData, String encryptedAESKey, PrivateKey rsaPrivateKey, SecretKey aesKey,String keys) throws Exception {
        String sql = "INSERT INTO file_uploads(file_name,Orginal_data,encrypted_data,encrypted_aes_key,rsa_private_key,aes_key,rsa_pkey)  VALUES (?, ?, ?, ?, ?, ?,?)";

        try 
        {
        	Connection connection = Dbase.getConnection();
             PreparedStatement preparedStatement = connection.prepareStatement(sql);

            preparedStatement.setString(1, fileName);  
            preparedStatement.setString(2, odata); 
            preparedStatement.setString(3, encryptedData);  
            preparedStatement.setString(4, encryptedAESKey);  
            preparedStatement.setString(5, keys);  
            preparedStatement.setString(6, aesKey.getEncoded().toString());  
            preparedStatement.setString(7, rsaPrivateKey.getEncoded().toString());  

            preparedStatement.executeUpdate();  
        } catch (SQLException e) {
            e.printStackTrace();
            throw new SQLException("Error storing file data in database.", e);
        }
    }
}
