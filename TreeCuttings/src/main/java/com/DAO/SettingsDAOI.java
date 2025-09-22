package com.DAO;

import com.entity.Settings;
import java.util.List;

public interface SettingsDAOI {

    // Fetch all settings
    List<Settings> getAll();

    // Update parameter value
    boolean update(int id, String value);
    
    public boolean insert(Settings s) ;
}
