package com.DAO;



import com.entity.Inspection;
import java.util.*;

public interface InspectionDAO {

    
	public boolean scheduleInspection(Inspection insp);
	
	public List<Inspection> addInspection();
}
