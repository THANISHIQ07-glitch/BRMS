package com.my.security;

import org.mindrot.jbcrypt.BCrypt;

public class TestBCrypt {
    public static void main(String[] args) {
        String hash = BCrypt.hashpw("test123", BCrypt.gensalt());
        System.out.println(hash);

        System.out.println(
            BCrypt.checkpw("test123", hash)
        );
    }
}

