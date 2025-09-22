package com.DAO;

import com.entity.HelpRequest;
import java.util.List;

public interface HelpRequestDAO {
    boolean saveHelpRequest(HelpRequest request);
    List<HelpRequest> getAllRequests();
}
