package com.example.coursemanagement.repository;

import com.example.coursemanagement.dto.CourseResponse;
import com.example.coursemanagement.dto.CourseResponseV2;
import com.example.coursemanagement.model.Course;
import com.example.coursemanagement.model.CourseStatus;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

@Repository
public interface CourseRepository extends JpaRepository<Course, Long> {
    boolean existsByTitle(String title);

    Course findByTitle(String title);

    boolean existsByIdAndStatus(Long id, CourseStatus status);

    @Query("SELECT c FROM Course c WHERE c.status = :status")
    Page<Course> findAllByStatus(@Param("status") CourseStatus status, Pageable pageable);

    @Query("""
            SELECT new com.example.coursemanagement.dto.CourseResponseV2(c.id, c.title, c.status)
            FROM Course c WHERE c.status = :status
""")
    Page<CourseResponseV2> findAllByStatusV2(@Param("status") CourseStatus status, Pageable pageable);
}
