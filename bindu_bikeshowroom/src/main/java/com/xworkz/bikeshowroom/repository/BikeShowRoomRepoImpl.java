package com.xworkz.bikeshowroom.repository;

import com.sun.org.apache.bcel.internal.generic.ARETURN;
import com.xworkz.bikeshowroom.dto.AddBikeDto;
import com.xworkz.bikeshowroom.dto.RescheduleDto;
import com.xworkz.bikeshowroom.entity.*;
import lombok.extern.slf4j.Slf4j;
import org.apache.commons.beanutils.BeanUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import javax.persistence.EntityManager;
import javax.persistence.EntityManagerFactory;
import javax.persistence.NoResultException;
import javax.persistence.Query;
import java.util.Collections;
import java.util.List;

@Slf4j
@Repository
public class BikeShowRoomRepoImpl implements BikeShowRoomRepo {

    @Autowired
    EntityManagerFactory entityManagerFactory;

    @Override
    public boolean admin(AdminEntity adminEntity) {

        boolean isSaved = false;
        EntityManager entityManager = entityManagerFactory.createEntityManager();

        try {
            entityManager.getTransaction().begin();
            entityManager.createNamedQuery("updateByEmail").setParameter("email", adminEntity.getEmail()).setParameter("createdBy", adminEntity.getCreatedBy()).setParameter("createdDate", adminEntity.getCreatedDate()).executeUpdate();
            entityManager.getTransaction().commit();
            isSaved = true;
        } catch (Exception e) {
            entityManager.getTransaction().rollback();
            log.info(e.getMessage());
        } finally {
            entityManager.close();
        }
        return isSaved;
    }

    @Override
    public Long isEmailExists(String email) {
        System.out.println(email);
        EntityManager entityManager = entityManagerFactory.createEntityManager();

        try {
            Long count = (Long) entityManager.createNamedQuery("countByEmail").setParameter("email", email).getSingleResult();
            System.out.println("count : " + count);
            return count;
        } catch (Exception e) {
            log.info(e.getMessage());
        } finally {
            entityManager.close();
        }
        return 0L;
    }

    @Override
    public Long isBranchExists(String branch) {

        EntityManager entityManager = entityManagerFactory.createEntityManager();
        try {
            Long count = (Long) entityManager.createNamedQuery("countByBranch").setParameter("branch", branch).getSingleResult();
            return count;
        } catch (Exception e) {
            log.info(e.getMessage());
        } finally {
            entityManager.close();
        }
        return 0L;
    }

    @Override
    public Long isContactNumberExists(Long contactNumber) {
        EntityManager entityManager = entityManagerFactory.createEntityManager();
        try {
            Long count = (Long) entityManager.createNamedQuery("countByContactNumber").setParameter("contactNumber", contactNumber).getSingleResult();
            return count;
        } catch (Exception e) {
            log.info(e.getMessage());
        } finally {
            entityManager.close();
        }
        return 0L;
    }

    @Override
    public boolean addShowrooms(AddShowroomEntity addShowroomEntity) {

        boolean isSaved = false;
        EntityManager entityManager = entityManagerFactory.createEntityManager();

        try {
            entityManager.getTransaction().begin();
            entityManager.persist(addShowroomEntity);
            entityManager.getTransaction().commit();
            isSaved = true;
        } catch (Exception e) {
            entityManager.getTransaction().rollback();
            log.info(e.getMessage());
        } finally {
            entityManager.close();
        }
        return isSaved;
    }

    @Override
    public Long isBikeExists(String bikeName) {
        EntityManager entityManager = entityManagerFactory.createEntityManager();
        try {
            Long count = (Long) entityManager.createNamedQuery("countByBike").setParameter("bikeName", bikeName).getSingleResult();
            return count;
        } catch (Exception e) {
            log.info(e.getMessage());
        } finally {
            entityManager.close();
        }
        return 0L;
    }

    @Override
    public Long totalNoOfBikes() {
        EntityManager entityManager = entityManagerFactory.createEntityManager();
        try {
            Long count = (Long) entityManager.createNamedQuery("totalNoOfBikes").getSingleResult();
            return count;
        } catch (Exception e) {
            log.info(e.getMessage());
        } finally {
            entityManager.close();
        }
        return 0L;
    }

    @Override
    public Long totalNoOfShowrooms() {
        EntityManager entityManager = entityManagerFactory.createEntityManager();
        try {
            Long count = (Long) entityManager.createNamedQuery("totalNoOfShowrooms").getSingleResult();
            return count;
        } catch (Exception e) {
            log.info(e.getMessage());
        } finally {
            entityManager.close();
        }
        return 0L;
    }

    @Override
    public Long totalNumberOfUsers() {
        EntityManager entityManager = entityManagerFactory.createEntityManager();
        try {
            Long count = (Long) entityManager.createNamedQuery("totalNoOfUsers").getSingleResult();
            return count;
        } catch (Exception e) {
            log.info(e.getMessage());
        } finally {
            entityManager.close();
        }
        return 0L;
    }

    @Override
    public Long isBikeExistsInShowroom(String bikeName) {
        EntityManager entityManager = entityManagerFactory.createEntityManager();
        try {
            Long count = (Long) entityManager.createNamedQuery("countByBikeInShowroom").setParameter("bikeName", bikeName).getSingleResult();
            return count;
        } catch (Exception e) {
            log.info(e.getMessage());
        } finally {
            entityManager.close();
        }
        return 0L;
    }

    @Override
    public boolean addBikes(AddBikeEntity addBikeEntity) {
        boolean isSaved = false;
        EntityManager entityManager = entityManagerFactory.createEntityManager();

        try {
            entityManager.getTransaction().begin();
            entityManager.persist(addBikeEntity);
            entityManager.getTransaction().commit();
            isSaved = true;
        } catch (Exception e) {
            entityManager.getTransaction().rollback();
            log.info(e.getMessage());
        } finally {
            entityManager.close();
        }
        return isSaved;
    }

    @Override
    public List<AddBikeEntity> getAllBikes() {
        EntityManager entityManager = entityManagerFactory.createEntityManager();
        List<AddBikeEntity> bikeEntities = null;
        try {
            Query query = entityManager.createNamedQuery("getAllBikes");
            bikeEntities = query.getResultList();
            System.out.println("All bikes : " + bikeEntities);
            return bikeEntities;
        } catch (Exception e) {
            log.info(e.getMessage());
        } finally {
            entityManager.close();
        }
        return null;
    }

    @Override
    public AddBikeEntity findById(int bikeId) {

        EntityManager entityManager = entityManagerFactory.createEntityManager();

        try {
            AddBikeEntity bikes = (AddBikeEntity) entityManager.createNamedQuery("findByBikeId").setParameter("bikeId", bikeId).getSingleResult();
            return bikes;
        } catch (Exception e) {
            log.info(e.getMessage());
        } finally {
            entityManager.close();
        }
        return null;
    }

    @Override
    public List<AddShowroomEntity> getAllShowrooms() {
        EntityManager entityManager = entityManagerFactory.createEntityManager();
        List<AddShowroomEntity> showroomEntities = null;
        try {
            Query query = entityManager.createNamedQuery("getAllShowrooms");
            showroomEntities = query.getResultList();
            System.out.println("All bikes : " + showroomEntities);
            return showroomEntities;
        } catch (Exception e) {
            log.info(e.getMessage());
        } finally {
            entityManager.close();
        }
        return null;
    }

    @Override
    public AddShowroomEntity findShowroomById(int showroomId) {
        EntityManager entityManager = entityManagerFactory.createEntityManager();

        try {
            AddShowroomEntity showroom = (AddShowroomEntity) entityManager.createNamedQuery("findByShowroomId").setParameter("showroomId", showroomId).getSingleResult();
            return showroom;
        } catch (Exception e) {
            log.info(e.getMessage());
        } finally {
            entityManager.close();
        }
        return null;
    }

    @Override
    public void assignBike(AddBikeEntity bike) {

        EntityManager entityManager = entityManagerFactory.createEntityManager();

        try {
            entityManager.getTransaction().begin();

            entityManager.createNamedQuery("updateAssignedBikes")
                    .setParameter("showroom", bike.getShowroom())
                    .setParameter("bikeId", bike.getId())
                    .executeUpdate();

            entityManager.getTransaction().commit();
        } catch (Exception e) {
            if (entityManager.getTransaction().isActive()) {
                entityManager.getTransaction().rollback();
            }
            log.error(e.getMessage());
        } finally {
            entityManager.close();
        }
    }

    @Override
    public List<AddBikeEntity> getUnassignedBikes() {
        EntityManager entityManager = entityManagerFactory.createEntityManager();
        List<AddBikeEntity> bikeEntities = null;
        try {
            Query query = entityManager.createNamedQuery("getUnassignedBikes");
            bikeEntities = query.getResultList();
            System.out.println("All bikes : " + bikeEntities);
            return bikeEntities;
        } catch (Exception e) {
            log.info(e.getMessage());
        } finally {
            entityManager.close();
        }
        return null;
    }

    @Override
    public String getShowroomNameByBikeId(String bikeName) {
        EntityManager entityManager = entityManagerFactory.createEntityManager();

        try {
            String name = (String) entityManager.createNamedQuery("getShowroomNameByBikeId").setParameter("bikeName", bikeName).getSingleResult();
            System.out.println("count : " + name);
            return name;
        } catch (Exception e) {
            log.info(e.getMessage());
        } finally {
            entityManager.close();
        }
        return null;

    }

    @Override
    public boolean validateAndSave(UserRegisterEntity registerEntity) {

        boolean isSaved = false;
        EntityManager entityManager = entityManagerFactory.createEntityManager();

        try {
            entityManager.getTransaction().begin();
            entityManager.persist(registerEntity);
            entityManager.getTransaction().commit();
            isSaved = true;
        } catch (Exception e) {
            entityManager.getTransaction().rollback();
            log.info(e.getMessage());
        } finally {
            entityManager.close();
        }
        return isSaved;


    }

    @Override
    public List<AddShowroomEntity> getShowroomsWithLessThanFiveBikes() {
        EntityManager entityManager = entityManagerFactory.createEntityManager();
        List<AddShowroomEntity> showroomEntities = null;
        try {
            Query query = entityManager.createNamedQuery("getShowroomsWithLessThanFiveBikes");
            showroomEntities = query.getResultList();
            return showroomEntities;
        } catch (Exception e) {
            log.info(e.getMessage());
        } finally {
            entityManager.close();
        }
        return null;
    }

    @Override
    public Long isUserEmailExists(String email) {
        EntityManager entityManager = entityManagerFactory.createEntityManager();

        try {
            Long count = (Long) entityManager.createNamedQuery("countByUserEmail").setParameter("email", email).getSingleResult();
            return count;
        } catch (Exception e) {
            log.info(e.getMessage());
        } finally {
            entityManager.close();
        }
        return 0L;
    }

    @Override
    public Long isUserContactExists(Long phoneNumber) {
        EntityManager entityManager = entityManagerFactory.createEntityManager();
        try {
            Long count = (Long) entityManager.createNamedQuery("countByUserContactNumber").setParameter("phoneNumber", phoneNumber).getSingleResult();
            return count;
        } catch (Exception e) {
            log.info(e.getMessage());
        } finally {
            entityManager.close();
        }
        return 0L;
    }

    @Override
    public List<UserRegisterEntity> getAllRegisteredUsers() {

        EntityManager entityManager = entityManagerFactory.createEntityManager();
        List<UserRegisterEntity> userRegisterEntities = null;
        try {
            Query query = entityManager.createNamedQuery("getAllRegisteredUsers");
            userRegisterEntities = query.getResultList();
            return userRegisterEntities;
        } catch (Exception e) {
            log.info(e.getMessage());
        } finally {
            entityManager.close();
        }
        return null;
    }

    @Override
    public List<RescheduleEntity> getRescheduledRecords() {
        EntityManager entityManager = entityManagerFactory.createEntityManager();
        List<RescheduleEntity> rescheduleEntities = null;
        try {
            Query query = entityManager.createNamedQuery("getRescheduledRecords");
            rescheduleEntities = query.getResultList();
            return rescheduleEntities;
        } catch (Exception e) {
            log.info(e.getMessage());
        } finally {
            entityManager.close();
        }
        return null;
    }

    @Override
    public List<AddBikeEntity> getBikesByShowrromId(Integer showroomId) {
        EntityManager entityManager = entityManagerFactory.createEntityManager();
        List<AddBikeEntity> bikeEntities = null;
        try {
            Query query = entityManager.createNamedQuery("getBikesByShowroomId").setParameter("showroomId", showroomId);
            bikeEntities = query.getResultList();
            return bikeEntities;
        } catch (Exception e) {
            log.info(e.getMessage());
        } finally {
            entityManager.close();
        }
        return null;
    }

    @Override
    public UserRegisterEntity getUserById(Integer id) {

        EntityManager entityManager = entityManagerFactory.createEntityManager();
        try {
           UserRegisterEntity usersById = (UserRegisterEntity) entityManager.createNamedQuery("getUserById").setParameter("id", id).getSingleResult();
           return usersById;
        } catch (NoResultException e) {
            return null;
        } finally {
            entityManager.close();
        }
    }

    @Override
    public UserRegisterEntity getUserByEmail(String email) {
        EntityManager entityManager = entityManagerFactory.createEntityManager();
        try {
            UserRegisterEntity usersByEmail = (UserRegisterEntity) entityManager.createNamedQuery("getUserByEmail").setParameter("email", email).getSingleResult();
            return usersByEmail;
        } catch (NoResultException e) {
            return null;
        } finally {
            entityManager.close();
        }
    }

    @Override
    public boolean updateUserRescheduleEntity(UserRegisterEntity registerEntity) {
        boolean isSaved = false;
        EntityManager entityManager = entityManagerFactory.createEntityManager();

        try {
            entityManager.getTransaction().begin();
            entityManager.createNamedQuery("updateUser").setParameter("reason", registerEntity.getReason()).setParameter("scheduleDate", registerEntity.getScheduleDate()).setParameter("scheduleTime", registerEntity.getScheduleTime()).setParameter("id",registerEntity.getId()).executeUpdate();

            RescheduleEntity rescheduleEntity = new RescheduleEntity();
            rescheduleEntity.setReason(registerEntity.getReason());
            rescheduleEntity.setScheduleDate(registerEntity.getScheduleDate());
            rescheduleEntity.setScheduleTime(registerEntity.getScheduleTime());
            rescheduleEntity.setRegisteredUserName(getUserById(registerEntity.getId()).getName());

            entityManager.persist(rescheduleEntity);

            entityManager.getTransaction().commit();
            isSaved = true;

        } catch (Exception e) {
            entityManager.getTransaction().rollback();
            log.info(e.getMessage());
        } finally {
            entityManager.close();
        }
        return isSaved;
    }

    @Override
    public boolean updateUsers(UserRegisterEntity entity) {
        boolean isUpdated = false;
        EntityManager entityManager = entityManagerFactory.createEntityManager();
        try {
            entityManager.getTransaction().begin();
            entityManager.merge(entity);
            entityManager.getTransaction().commit();
            return isUpdated = true;
        } catch (Exception e) {
            log.info(e.getMessage());
        } finally {
            entityManager.close();
        }
        return isUpdated;
    }

    @Override
    public boolean updateUsersReschedule(UserRegisterEntity registerEntity) {

        boolean isSaved = false;
        EntityManager entityManager = entityManagerFactory.createEntityManager();

        try {
            entityManager.getTransaction().begin();
            entityManager.createNamedQuery("updateUserReschedule").setParameter("scheduleDate", registerEntity.getScheduleDate()).setParameter("scheduleTime", registerEntity.getScheduleTime()).setParameter("bike", registerEntity.getBike()).setParameter("showroom", registerEntity.getShowroom()).setParameter("id",registerEntity.getId()).executeUpdate();
            entityManager.getTransaction().commit();
            isSaved = true;

        } catch (Exception e) {
            entityManager.getTransaction().rollback();
            log.info(e.getMessage());
        } finally {
            entityManager.close();
        }
        return isSaved;

    }

    @Override
    public void unlockUserAccount(String email) {

        EntityManager entityManager = entityManagerFactory.createEntityManager();

        try {
            entityManager.getTransaction().begin();
            Query query = entityManager.createNamedQuery("unlockAccount");
            query.setParameter("email", email);
            query.executeUpdate();
            entityManager.getTransaction().commit();
        } catch (Exception e) {
            entityManager.getTransaction().rollback();
            log.info(e.getMessage());
        } finally {
            entityManager.close();
        }
    }

    @Override
    public void updateUserFailedAttempt(UserRegisterEntity registerEntity) {

        EntityManager entityManager = entityManagerFactory.createEntityManager();

        try {
            entityManager.getTransaction().begin();
            entityManager.createNamedQuery("updateUserFailedAttempt").setParameter("failedAttempts", registerEntity.getFailedAttempts()).setParameter("email",registerEntity.getEmail()).executeUpdate();

        } catch (Exception e) {
            entityManager.getTransaction().rollback();
            log.info(e.getMessage());
        } finally {
            entityManager.close();
        }
    }

    @Override
    public boolean updateUserPassword(UserRegisterEntity userRegister) {
        boolean isUpdated = false;
        EntityManager entityManager = entityManagerFactory.createEntityManager();

        try {
            entityManager.getTransaction().begin();
            entityManager.createNamedQuery("updateUserPassword").setParameter("password", userRegister.getPassword()).setParameter("email",userRegister.getEmail()).executeUpdate();
            isUpdated = true;
        } catch (Exception e) {
            entityManager.getTransaction().rollback();
            log.info(e.getMessage());
        } finally {
            entityManager.close();
        }
        return isUpdated;
    }
}


