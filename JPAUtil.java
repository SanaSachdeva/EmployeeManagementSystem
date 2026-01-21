package org.tk.util;


import jakarta.persistence.*;

public class JPAUtil {

    private static EntityManagerFactory emf =
            Persistence.createEntityManagerFactory("empPU");

    public static EntityManager getEntityManager() {
        return emf.createEntityManager();
    }
}
