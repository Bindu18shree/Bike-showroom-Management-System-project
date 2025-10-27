package com.xworkz.bikeshowroom.repository;

import com.xworkz.bikeshowroom.dto.AddBikeDto;
import com.xworkz.bikeshowroom.entity.*;

import java.util.List;

public interface BikeShowRoomRepo {

    boolean admin(AdminEntity adminEntity);

    Long isEmailExists(String email);

    Long isBranchExists(String branch);

    Long isContactNumberExists(Long contactNumber);

    boolean addShowrooms(AddShowroomEntity addShowroomEntity);

    Long isBikeExists(String bikeName);

    Long totalNoOfBikes();

    Long totalNoOfShowrooms();

    Long totalNumberOfUsers();

    Long isBikeExistsInShowroom(String bikeName);

    boolean addBikes(AddBikeEntity addBikeEntity);

    List<AddBikeEntity> getAllBikes();

    AddBikeEntity findById(int bikeId);

    List<AddShowroomEntity> getAllShowrooms();

    AddShowroomEntity findShowroomById(int showroomId);

    void assignBike(AddBikeEntity bike);

    List<AddBikeEntity> getUnassignedBikes();

    String getShowroomNameByBikeId(String bikeName);

    boolean validateAndSave(UserRegisterEntity registerEntity);

    List<AddShowroomEntity> getShowroomsWithLessThanFiveBikes();

    Long isUserEmailExists(String email);

    Long isUserContactExists(Long phoneNumber);

    List<UserRegisterEntity> getAllRegisteredUsers();

    List<RescheduleEntity> getRescheduledRecords();

    List<AddBikeEntity> getBikesByShowrromId(Integer showroomId);

    UserRegisterEntity getUserById(Integer id);

    UserRegisterEntity getUserByEmail(String email);

    boolean updateUserRescheduleEntity(UserRegisterEntity registerEntity);

    boolean updateUsers(UserRegisterEntity entity);

    boolean updateUsersReschedule(UserRegisterEntity registerEntity);

    void unlockUserAccount(String email);

    void updateUserFailedAttempt(UserRegisterEntity registerEntity);

    boolean updateUserPassword(UserRegisterEntity userRegister);
}
