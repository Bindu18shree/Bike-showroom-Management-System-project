package com.xworkz.bikeshowroom.entity;

import lombok.Data;

import javax.persistence.*;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.List;

@Data
@Entity
@Table(name = "user_registration_list")
@NamedQuery(name = "countByUserEmail", query = "select count(s.email) from UserRegisterEntity s where s.email = :email")
@NamedQuery(name = "countByUserContactNumber", query = "select count(s.phoneNumber) from UserRegisterEntity s where s.phoneNumber = :phoneNumber")
@NamedQuery(name = "getAllRegisteredUsers", query = "select entity from UserRegisterEntity entity")
@NamedQuery(name = "getUserById", query = "select u from UserRegisterEntity u where u.id = :id")
@NamedQuery(name = "getUserByEmail", query = "select u from UserRegisterEntity u where u.email = :email")
@NamedQuery(name = "updateUser", query = "update UserRegisterEntity a set a.reason =:reason, a.scheduleTime =:scheduleTime, a.scheduleDate = :scheduleDate where a.id=:id")
@NamedQuery(name = "updateUserReschedule", query = "update UserRegisterEntity a set a.scheduleDate =:scheduleDate, a.scheduleTime =:scheduleTime, a.bike = :bike, a.showroom =:showroom where a.id=:id")
@NamedQuery(name = "updateUserFailedAttempt", query = "update UserRegisterEntity a set a.failedAttempts = :failedAttempts where a.email=:email")
@NamedQuery(name = "totalNoOfUsers", query = "select count(b) from UserRegisterEntity b")
@NamedQuery(name = "unlockAccount", query = "update UserRegisterEntity user set user.accountLocked = false, user.failedAttempts = 0, user.lockTime = null where user.email=:email")
@NamedQuery(name = "updateUserPassword", query = "update UserRegisterEntity user set user.password = :password where user.email = :email")
public class UserRegisterEntity extends AbstractAuditEntity{

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id")
    private Integer id;
    @Column(name = "name")
    private String name;
    @Column(name = "phone_number")
    private Long phoneNumber;
    @Column(name = "email")
    private String email;
    @Column(name = "DOB")
    private String dateOfBirth;
    @Column(name = "dl_number")
    private String dlNumber;
    @Column(name = "address")
    private String address;
    @Column(name = "bike")
    private String bike;
    @Column(name = "showroom")
    private String showroom;
    @Column(name = "schedule_date")
    private String scheduleDate;
    @Column(name = "schedule_time")
    private String scheduleTime;
    @Column(name = "reason")
    private String reason;
    @Column(name = "password")
    private String password;
    @Column(name = "failed_attempts")
    private Integer failedAttempts=-1;
    @Column(name = "account_locked")
    private Boolean accountLocked = false;
    @Column(name = "lock_time")
    private LocalDateTime lockTime;
    @Column(name = "profile_image")
    private String profileImage;
}
