package com.xworkz.bikeshowroom.service;

import com.xworkz.bikeshowroom.dto.*;
import com.xworkz.bikeshowroom.entity.AddShowroomEntity;
import com.xworkz.bikeshowroom.entity.UserRegisterEntity;

import javax.persistence.criteria.CriteriaBuilder;
import java.time.LocalDateTime;
import java.util.List;

public interface BikeShowRoomService {

    boolean admin(AdminDto adminDto);

    String autoGenerateOtp(int length);

    String autoGeneratePassword(int length);

    void sendOtp(String email, String otp);

    void sendPassword(String email, String password);

    Long isEmailExists(String email);

    String generateOtp(String email);

    Long isBranchExists(String branch);

    Long isContactNumberExists(Long contactNumber);

    boolean addShowrooms(AddShowroomDto addShowroomDto);

    Long isBikeExists(String bikeName);

    Long totalNumberOfBikes();

    Long totalNumberOfShowrooms();

    Long totalNumberOfUsers();

    Long isBikeExistsInShowrrom(String bikeName);

    boolean addBikes(AddBikeDto addBikeDto);

    List<AddBikeDto> getAllBikes();

    List<AddBikeDto>  getUnassignedBikes();

    AddBikeDto getBikeById(int bikeId);

    AddShowroomDto getShowroomById(int showroomId);

    List<AddShowroomDto> getShowrooms();

    List<AddBikeDto> getBikesByShowroomId(Integer showroomId);

    boolean assignBikeToShowroom(int bikeId, int showroomId);

    String getShowroomNameByBikeId(String bikeName);

    boolean validateUserAndSave(UserRegisterDto userRegisterDto);

    List<AddShowroomDto> getShowroomsWithLessThanFiveBikes();

    Long isUserEmailExists(String email);

    Long isUserContactExists(Long phoneNumber);

    List<UserRegisterDto> getAllRegisteredUsers();

    List<RescheduleDto> getRescheduledRecords();

    boolean updateUserForReschedule(RescheduleDto rescheduleDto);

    String validateUserSignIn(UserRegisterDto userRegisterDto);

    boolean updateUser(UserRegisterDto userRegisterDto);

    boolean updateUserReschedule(UserRegisterDto userRegisterDto);

    void increaseFailedAttempts(String email);

    void lockUserAccount(String email);

    void resetFailedAttempts(String email);

    UserRegisterEntity getUserByEmail(String email);

    boolean unlockAccount(String email);

    LocalDateTime getUnlockTime(String email);

    boolean setUserPassword(UserRegisterDto userRegisterDto);

    boolean updateUserPassword(UserRegisterDto userRegisterDto);
}
