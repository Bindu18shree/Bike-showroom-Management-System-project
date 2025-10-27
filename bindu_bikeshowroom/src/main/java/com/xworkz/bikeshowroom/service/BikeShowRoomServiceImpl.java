package com.xworkz.bikeshowroom.service;

import com.xworkz.bikeshowroom.dto.*;
import com.xworkz.bikeshowroom.entity.*;
import com.xworkz.bikeshowroom.repository.BikeShowRoomRepo;
import lombok.extern.slf4j.Slf4j;
import org.apache.commons.beanutils.BeanUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;

import javax.mail.*;
import javax.mail.internet.InternetAddress;
import javax.mail.internet.MimeMessage;
import java.lang.reflect.InvocationTargetException;
import java.security.SecureRandom;
import java.time.LocalDateTime;
import java.util.*;

@Slf4j
@Service
public class BikeShowRoomServiceImpl implements BikeShowRoomService {

    private static final int maxFailedAttempts = 3;

    @Autowired
    BikeShowRoomRepo bikeShowRoomRepo;

    @Autowired
    PasswordEncoder passwordEncoder;

    @Override
    public boolean admin(AdminDto adminDto) {
        boolean isUpdated = false;

        AdminEntity adminEntity = new AdminEntity();

        if (adminDto.getOtp() != null) {

            try {
                adminEntity.setCreatedBy(adminDto.getEmail());
                adminEntity.setCreatedDate(LocalDateTime.now());
                BeanUtils.copyProperties(adminEntity, adminDto);
            } catch (IllegalAccessException | InvocationTargetException e) {
                log.error(e.getMessage());
            }
            isUpdated = bikeShowRoomRepo.admin(adminEntity);
        }
        return isUpdated = true;
    }

    @Override
    public String autoGenerateOtp(int length) {

        SecureRandom secureRandom = new SecureRandom();
        StringBuilder otp = new StringBuilder();

        for (int i = 0; i < length; i++) {

            otp.append(secureRandom.nextInt(10));
        }
        return otp.toString();
    }

    @Override
    public String autoGeneratePassword(int length) {
        String characters = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789!@#$%&*";
        Random random = new SecureRandom();
        StringBuilder password = new StringBuilder();

        for (int i = 0; i < length; i++) {
            password.append(characters.charAt(random.nextInt(characters.length())));
        }
        return password.toString();
    }

    @Override
    public void sendOtp(String email, String otp) {

        final String username = "bindushreep.xworkz@gmail.com";
        final String userPassword = "okmq qcnn wjtt outo";

        Properties prop = new Properties();
        prop.put("mail.smtp.host", "smtp.gmail.com");
        prop.put("mail.smtp.port", "587");
        prop.put("mail.smtp.auth", "true");
        prop.put("mail.smtp.starttls.enable", "true"); //TLS

        Session session = Session.getInstance(prop,
                new javax.mail.Authenticator() {
                    protected PasswordAuthentication getPasswordAuthentication() {
                        return new PasswordAuthentication(username, userPassword);
                    }
                });

        try {

            Message message = new MimeMessage(session);
            message.setFrom(new InternetAddress(username));
            message.setRecipients(
                    Message.RecipientType.TO,
                    InternetAddress.parse(email)
            );
            message.setSubject("Auto-Generated Password");
            message.setText("Dear user," + "OTP generated is " + otp + ".Please use the same to login");

            Transport.send(message);

            log.info("Email sent successfully to :" + email);

        } catch (MessagingException e) {
            log.info(e.getMessage());
        }
    }

    @Override
    public void sendPassword(String email, String password) {

        final String username = "bindushreep.xworkz@gmail.com";
        final String userPassword = "okmq qcnn wjtt outo";

        Properties prop = new Properties();
        prop.put("mail.smtp.host", "smtp.gmail.com");
        prop.put("mail.smtp.port", "587");
        prop.put("mail.smtp.auth", "true");
        prop.put("mail.smtp.starttls.enable", "true"); //TLS

        Session session = Session.getInstance(prop,
                new javax.mail.Authenticator() {
                    protected PasswordAuthentication getPasswordAuthentication() {
                        return new PasswordAuthentication(username, userPassword);
                    }
                });

        try {

            Message message = new MimeMessage(session);
            message.setFrom(new InternetAddress(username));
            message.setRecipients(
                    Message.RecipientType.TO,
                    InternetAddress.parse(email)
            );
            message.setSubject("Auto-Generated Password");
            message.setText("Dear user," + "your auto generated password is " + password + ".Please use the same to login");

            Transport.send(message);

            log.info("Email sent successfully to :" + email);

        } catch (MessagingException e) {
            log.info(e.getMessage());
        }

    }

    @Override
    public String generateOtp(String email) {
        String otp = null;
        if (email != null && isEmailExists(email) == 1) {
            otp = autoGenerateOtp(6);
            sendOtp(email, otp);
        }
        log.info("Otp sent : " + otp);
        return otp;
    }

    @Override
    public Long isBranchExists(String branch) {
        return bikeShowRoomRepo.isBranchExists(branch);
    }

    @Override
    public Long isContactNumberExists(Long contactNumber) {
        return bikeShowRoomRepo.isContactNumberExists(contactNumber);
    }

    @Override
    public boolean addShowrooms(AddShowroomDto addShowroomDto) {

        boolean isSaved = false;

        AddShowroomEntity addShowroomEntity = new AddShowroomEntity();

        if (addShowroomDto != null) {
            try {
                addShowroomEntity.setImage(addShowroomDto.getImage());
                BeanUtils.copyProperties(addShowroomEntity, addShowroomDto);
            } catch (IllegalAccessException | InvocationTargetException e) {
                log.error(e.getMessage());
            }

        }
        bikeShowRoomRepo.addShowrooms(addShowroomEntity);
        return isSaved = true;

    }

    @Override
    public Long isBikeExists(String bikeName) {
        return bikeShowRoomRepo.isBikeExists(bikeName);
    }

    @Override
    public Long totalNumberOfBikes() {

        return bikeShowRoomRepo.totalNoOfBikes();
    }

    @Override
    public Long totalNumberOfShowrooms() {
        return bikeShowRoomRepo.totalNoOfShowrooms();
    }

    @Override
    public Long totalNumberOfUsers() {
        return bikeShowRoomRepo.totalNumberOfUsers();
    }

    @Override
    public Long isBikeExistsInShowrrom(String bikeName) {
        return bikeShowRoomRepo.isBikeExistsInShowroom(bikeName);
    }

    @Override
    public boolean addBikes(AddBikeDto addBikeDto) {
        boolean isSaved = false;

        AddBikeEntity addBikeEntity = new AddBikeEntity();

        if (addBikeEntity != null) {
            try {
                addBikeEntity.setBikeImages(addBikeDto.getBikeImages());
                BeanUtils.copyProperties(addBikeEntity, addBikeDto);
            } catch (IllegalAccessException | InvocationTargetException e) {
                log.error(e.getMessage());
            }

        }
        bikeShowRoomRepo.addBikes(addBikeEntity);
        return isSaved = true;
    }

    @Override
    public List<AddBikeDto> getAllBikes() {
        List<AddBikeDto> bikeDtos = new ArrayList<>();
        List<AddBikeEntity> bikeEntities = bikeShowRoomRepo.getAllBikes();

        Iterator<AddBikeEntity> iterator = bikeEntities.iterator();
        while (iterator.hasNext()) {
            AddBikeEntity bike = iterator.next();
            AddBikeDto bikeDto = new AddBikeDto();
            try {
                BeanUtils.copyProperties(bikeDto, bike);
            } catch (IllegalAccessException | InvocationTargetException e) {
                throw new RuntimeException(e);
            }
            bikeDtos.add(bikeDto);

        }

        return bikeDtos;
    }

    @Override
    public List<AddBikeDto> getUnassignedBikes() {
        List<AddBikeDto> bikeDtos = new ArrayList<>();
        List<AddBikeEntity> bikeEntities = bikeShowRoomRepo.getUnassignedBikes();

        Iterator<AddBikeEntity> iterator = bikeEntities.iterator();
        while (iterator.hasNext()) {
            AddBikeEntity bike = iterator.next();
            AddBikeDto bikeDto = new AddBikeDto();
            try {
                BeanUtils.copyProperties(bikeDto, bike);
            } catch (IllegalAccessException | InvocationTargetException e) {
                throw new RuntimeException(e);
            }
            bikeDtos.add(bikeDto);
        }

        return bikeDtos;

    }

    @Override
    public AddBikeDto getBikeById(int bikeId) {
        AddBikeDto bikeDto = new AddBikeDto();
        AddBikeEntity entity = bikeShowRoomRepo.findById(bikeId);
        try {
            BeanUtils.copyProperties(bikeDto, entity);
        } catch (IllegalAccessException | InvocationTargetException e) {
            log.error(e.getMessage());
        }

        return bikeDto;
    }

    @Override
    public AddShowroomDto getShowroomById(int showroomId) {
        AddShowroomDto showroomDto = new AddShowroomDto();
        AddShowroomEntity entity = bikeShowRoomRepo.findShowroomById(showroomId);
        try {
            BeanUtils.copyProperties(showroomDto, entity);
        } catch (IllegalAccessException | InvocationTargetException e) {
            log.error(e.getMessage());
        }

        return showroomDto;
    }

    @Override
    public List<AddShowroomDto> getShowrooms() {
        List<AddShowroomDto> showroomDtos = new ArrayList<>();
        List<AddShowroomEntity> showroomEntities = bikeShowRoomRepo.getAllShowrooms();

        Iterator<AddShowroomEntity> iterator = showroomEntities.iterator();
        while (iterator.hasNext()) {
            AddShowroomEntity addShowroomEntity = iterator.next();
            AddShowroomDto showroomDto = new AddShowroomDto();
            try {
                BeanUtils.copyProperties(showroomDto, addShowroomEntity);
            } catch (IllegalAccessException | InvocationTargetException e) {
                throw new RuntimeException(e);
            }
            showroomDtos.add(showroomDto);

        }

        return showroomDtos;
    }

    @Override
    public List<AddBikeDto> getBikesByShowroomId(Integer showroomId) {
        List<AddBikeDto> addBikeDtos = new ArrayList<>();
        List<AddBikeEntity> bikeEntities = bikeShowRoomRepo.getBikesByShowrromId(showroomId);

        Iterator<AddBikeEntity> iterator = bikeEntities.iterator();
        while (iterator.hasNext()) {
            AddBikeEntity addBikeEntity = iterator.next();
            AddBikeDto bikeDto = new AddBikeDto();
            try {
                BeanUtils.copyProperties(bikeDto, addBikeEntity);
            } catch (IllegalAccessException | InvocationTargetException e) {
                throw new RuntimeException(e);
            }
            addBikeDtos.add(bikeDto);
        }
        return addBikeDtos;
    }

    @Override
    public boolean assignBikeToShowroom(int bikeId, int showroomId) {

        AddBikeEntity bike = bikeShowRoomRepo.findById(bikeId);
        AddShowroomEntity showroom = bikeShowRoomRepo.findShowroomById(showroomId);

        if (bike != null && showroom != null) {
            bike.setShowroom(showroom);
            bikeShowRoomRepo.assignBike(bike);
            return true;
        }

        return false;
    }

    @Override
    public String getShowroomNameByBikeId(String bikeName) {
        return bikeShowRoomRepo.getShowroomNameByBikeId(bikeName);
    }

    @Override
    public boolean validateUserAndSave(UserRegisterDto userRegisterDto) {

        boolean isValid = false;

        String generatedPassword = autoGeneratePassword(8);
        log.info("Auto generated password for user : " + generatedPassword);

        String encryptedPassword = passwordEncoder.encode(generatedPassword);
        userRegisterDto.setPassword(encryptedPassword);
        sendPassword(userRegisterDto.getEmail(), generatedPassword);


        UserRegisterEntity registerEntity = new UserRegisterEntity();

        if (userRegisterDto != null) {

            try {
                registerEntity.setCreatedBy(userRegisterDto.getName());
                registerEntity.setCreatedDate(LocalDateTime.now());
                BeanUtils.copyProperties(registerEntity, userRegisterDto);
            } catch (IllegalAccessException | InvocationTargetException e) {
                log.info(e.getMessage());
            }
        }
        bikeShowRoomRepo.validateAndSave(registerEntity);
        return isValid = true;

    }

    @Override
    public List<AddShowroomDto> getShowroomsWithLessThanFiveBikes() {

        List<AddShowroomDto> showroomDtos = new ArrayList<>();
        List<AddShowroomEntity> showroomEntities = bikeShowRoomRepo.getShowroomsWithLessThanFiveBikes();

        Iterator<AddShowroomEntity> iterator = showroomEntities.iterator();
        while (iterator.hasNext()) {
            AddShowroomEntity showroom = iterator.next();
            AddShowroomDto showroomDto = new AddShowroomDto();
            try {
                BeanUtils.copyProperties(showroomDto, showroom);
            } catch (IllegalAccessException | InvocationTargetException e) {
                throw new RuntimeException(e);
            }
            showroomDtos.add(showroomDto);
        }

        return showroomDtos;
    }

    @Override
    public Long isUserEmailExists(String email) {
        return bikeShowRoomRepo.isUserEmailExists(email);
    }

    @Override
    public Long isUserContactExists(Long phoneNumber) {
        return bikeShowRoomRepo.isUserContactExists(phoneNumber);
    }

    @Override
    public List<UserRegisterDto> getAllRegisteredUsers() {

        List<UserRegisterDto> userDtos = new ArrayList<>();
        List<UserRegisterEntity> userEntities = bikeShowRoomRepo.getAllRegisteredUsers();

        Iterator<UserRegisterEntity> iterator = userEntities.iterator();
        while (iterator.hasNext()) {
            UserRegisterEntity user = iterator.next();
            UserRegisterDto userDto = new UserRegisterDto();
            try {
                BeanUtils.copyProperties(userDto, user);
            } catch (IllegalAccessException | InvocationTargetException e) {
                log.info(e.getMessage());
            }
            userDtos.add(userDto);

        }
        return userDtos;
    }

    @Override
    public List<RescheduleDto> getRescheduledRecords() {
        List<RescheduleDto> rescheduleDtos = new ArrayList<>();
        List<RescheduleEntity> rescheduleEntities = bikeShowRoomRepo.getRescheduledRecords();

        Iterator<RescheduleEntity> iterator = rescheduleEntities.iterator();
        while (iterator.hasNext()) {
            RescheduleEntity rescheduleEntity = iterator.next();
            RescheduleDto rescheduleDto = new RescheduleDto();
            try {
                BeanUtils.copyProperties(rescheduleDto, rescheduleEntity);
            } catch (IllegalAccessException | InvocationTargetException e) {
                log.info(e.getMessage());
            }
            rescheduleDtos.add(rescheduleDto);

        }
        return rescheduleDtos;
    }

    @Override
    public boolean updateUserForReschedule(RescheduleDto rescheduleDto) {

        System.out.println("User for updating : " + rescheduleDto);

        boolean isUpdated = false;

        UserRegisterEntity registerEntity = new UserRegisterEntity();
//        RescheduleEntity rescheduleEntity = new RescheduleEntity();

        if (rescheduleDto != null) {
            try {
                BeanUtils.copyProperties(registerEntity, rescheduleDto);
            } catch (IllegalAccessException | InvocationTargetException e) {
                log.info(e.getMessage());
            }
            isUpdated = bikeShowRoomRepo.updateUserRescheduleEntity(registerEntity);
        }
        return isUpdated = true;
    }

    @Override
    public String validateUserSignIn(UserRegisterDto userRegisterDto) {

        UserRegisterEntity registerEntity = bikeShowRoomRepo.getUserByEmail(userRegisterDto.getEmail());

        if (registerEntity == null) {
            return "User not found";
        }
        if (registerEntity.getFailedAttempts() == -1) {
            return "Set  user password";
        }

        //check if the account is locked
        if (registerEntity.getAccountLocked()) {
            LocalDateTime unlockTime = registerEntity.getLockTime().plusMinutes(2);

            if (LocalDateTime.now().isAfter(unlockTime)) {
                unlockAccount(userRegisterDto.getEmail());
                return "UnlockedAccount";
            } else {
                return "Locked";
            }
        }
        // password validation
        if (userRegisterDto.getPassword() != null && passwordEncoder.matches(userRegisterDto.getPassword(), registerEntity.getPassword())) {
            resetFailedAttempts(userRegisterDto.getEmail());
            registerEntity.setFailedAttempts(0);
            registerEntity.setId(registerEntity.getId());
            bikeShowRoomRepo.updateUsers(registerEntity);
            return "success";
        } else {
            increaseFailedAttempts(userRegisterDto.getEmail());
            int updatedSignInAttempts = registerEntity.getFailedAttempts() + 1;
            registerEntity.setFailedAttempts(updatedSignInAttempts);
            bikeShowRoomRepo.updateUsers(registerEntity);
            if (registerEntity.getFailedAttempts() > maxFailedAttempts) {
                lockUserAccount(userRegisterDto.getEmail());
                return "Locked";
            }
            return "Invalid password";
        }
    }

    @Override
    public boolean updateUser(UserRegisterDto userRegisterDto) {

        boolean isUpdated = false;
        UserRegisterEntity entity = new UserRegisterEntity();
        UserRegisterEntity userRegister = bikeShowRoomRepo.getUserByEmail(userRegisterDto.getEmail());

        if (userRegisterDto != null) {

            try {
                entity.setCreatedBy(userRegister.getCreatedBy());
                entity.setCreatedDate(userRegister.getCreatedDate());
                entity.setUpdatedBy(userRegister.getName());
                entity.setUpdatedDate(LocalDateTime.now());
                entity.setFailedAttempts(userRegister.getFailedAttempts());
                entity.setAccountLocked(userRegister.getAccountLocked());
                entity.setLockTime(userRegister.getLockTime());
                entity.setProfileImage(userRegisterDto.getProfileImage());
                BeanUtils.copyProperties(entity, userRegisterDto);
            } catch (IllegalAccessException | InvocationTargetException e) {
                throw new RuntimeException(e);
            }
            isUpdated = bikeShowRoomRepo.updateUsers(entity);
        }
        return isUpdated;

    }

    @Override
    public boolean updateUserReschedule(UserRegisterDto userRegisterDto) {
        boolean isUpdated = false;
        UserRegisterEntity entity = new UserRegisterEntity();
        UserRegisterEntity userRegister = bikeShowRoomRepo.getUserByEmail(userRegisterDto.getEmail());

        if (userRegisterDto != null) {
                entity.setId(userRegister.getId());
                entity.setScheduleDate(userRegisterDto.getScheduleDate());
                entity.setScheduleTime(userRegisterDto.getScheduleTime());
                entity.setBike(userRegisterDto.getBike());
                entity.setShowroom(userRegisterDto.getShowroom());
            isUpdated = bikeShowRoomRepo.updateUsersReschedule(entity);
        }
        return isUpdated;
    }

    @Override
    public void increaseFailedAttempts(String email) {

        UserRegisterEntity registerEntity = bikeShowRoomRepo.getUserByEmail(email);
        if (registerEntity != null) {
            int newFailedAttempts = registerEntity.getFailedAttempts() + 1;
            registerEntity.setFailedAttempts(newFailedAttempts);
            if (newFailedAttempts > maxFailedAttempts) {
                lockUserAccount(email);
            } else {
                bikeShowRoomRepo.updateUsers(registerEntity);
            }
        }
    }

    @Override
    public void lockUserAccount(String email) {

        UserRegisterEntity registerEntity = bikeShowRoomRepo.getUserByEmail(email);
        if (registerEntity != null) {
            registerEntity.setAccountLocked(true);
            registerEntity.setLockTime(LocalDateTime.now());
            bikeShowRoomRepo.updateUsers(registerEntity);
            log.info("User account locked at : " + registerEntity.getLockTime());
        }
    }

    @Override
    public void resetFailedAttempts(String email) {

        UserRegisterEntity registerEntity = bikeShowRoomRepo.getUserByEmail(email);
        if (registerEntity != null) {
            registerEntity.setFailedAttempts(0);
            registerEntity.setAccountLocked(false);
            registerEntity.setLockTime(null);
            bikeShowRoomRepo.updateUsers(registerEntity);
        }
    }

    @Override
    public UserRegisterEntity getUserByEmail(String email) {
        UserRegisterEntity registerEntity = bikeShowRoomRepo.getUserByEmail(email);
        if (registerEntity != null) {
            return registerEntity;
        } else {
            return null;
        }
    }

    @Override
    public boolean unlockAccount(String email) {
        boolean isAccountUnlocked = false;

        UserRegisterEntity registerEntity = bikeShowRoomRepo.getUserByEmail(email);

        if (registerEntity != null && registerEntity.getAccountLocked()) {
            registerEntity.setAccountLocked(false);
            registerEntity.setFailedAttempts(0);
            registerEntity.setLockTime(null);
            bikeShowRoomRepo.updateUsers(registerEntity);
            isAccountUnlocked = true;
        }

        return isAccountUnlocked;
    }

    @Override
    public LocalDateTime getUnlockTime(String email) {
        UserRegisterEntity registerEntity = bikeShowRoomRepo.getUserByEmail(email);

        if (registerEntity != null && registerEntity.getAccountLocked() && registerEntity.getLockTime() != null) {
            return registerEntity.getLockTime().plusMinutes(2);
        }
        return null;
    }

    @Override
    public boolean setUserPassword(UserRegisterDto userRegisterDto) {
        boolean isSet = false;

        UserRegisterEntity userRegister = bikeShowRoomRepo.getUserByEmail(userRegisterDto.getEmail());

        if (userRegister != null &&
                passwordEncoder.matches(userRegisterDto.getPassword(), userRegister.getPassword()) &&
                userRegister.getFailedAttempts() == -1) {

            userRegister.setFailedAttempts(0);
            userRegister.setAccountLocked(false);
            bikeShowRoomRepo.updateUsers(userRegister);
            isSet = true;
        }

        return isSet;
    }


    @Override
    public boolean updateUserPassword(UserRegisterDto userRegisterDto) {

        System.out.println("Password set by user in service : " + userRegisterDto);
        UserRegisterEntity entity = bikeShowRoomRepo.getUserByEmail(userRegisterDto.getEmail());
        if (entity != null) {
            entity.setPassword(passwordEncoder.encode(userRegisterDto.getPassword()));
            entity.setFailedAttempts(0);
            bikeShowRoomRepo.updateUsers(entity);
            return true;
        }
        return false;

    }

    @Override
    public Long isEmailExists(String email) {
        return bikeShowRoomRepo.isEmailExists(email);
    }

}
