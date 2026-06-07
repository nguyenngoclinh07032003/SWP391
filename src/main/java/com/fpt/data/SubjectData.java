package com.fpt.data;

import com.fpt.model.Subject;
import java.util.*;

/**
 * Data layer — kết nối database thực tế tại đây.
 * Hiện tại trả về danh sách rỗng, chờ tích hợp DB.
 */
public class SubjectData {

    private static final List<Subject> SUBJECTS = new ArrayList<>();

    // TODO: Thay thế bằng kết nối database (JDBC / JPA)
    // Ví dụ: load từ MySQL, SQL Server, ...

    /** Tìm theo code hoặc name (case-insensitive) */
    public static List<Subject> search(String type, String keyword) {
        if (keyword == null || keyword.trim().isEmpty()) return Collections.emptyList();
        String kw = keyword.trim().toLowerCase();
        List<Subject> result = new ArrayList<>();
        for (Subject s : SUBJECTS) {
            if ("code".equalsIgnoreCase(type)) {
                if (s.getSubjectCode().toLowerCase().contains(kw)) result.add(s);
            } else {
                if (s.getSubjectNameEn().toLowerCase().contains(kw)
                        || s.getSubjectNameVi().toLowerCase().contains(kw)) result.add(s);
            }
        }
        return result;
    }

    /** Lấy 1 subject theo code chính xác */
    public static Subject findByCode(String code) {
        if (code == null) return null;
        for (Subject s : SUBJECTS) {
            if (s.getSubjectCode().equalsIgnoreCase(code.trim())) return s;
        }
        return null;
    }

    /** Lấy learning path (chuỗi tiên quyết) của 1 môn */
    public static List<String> getLearningPath(String code) {
        List<String> path = new ArrayList<>();
        Set<String> visited = new HashSet<>();
        buildPath(code.toUpperCase().trim(), path, visited);
        return path;
    }

    private static void buildPath(String code, List<String> path, Set<String> visited) {
        if (visited.contains(code)) return;
        visited.add(code);
        Subject s = findByCode(code);
        if (s != null && s.getPreRequisite() != null && !s.getPreRequisite().trim().isEmpty()) {
            String[] prereqs = s.getPreRequisite().split("[,;]");
            for (String pre : prereqs) {
                buildPath(pre.trim(), path, visited);
            }
        }
        path.add(code);
    }

    /** Lấy danh sách môn mà môn này là tiên quyết của */
    public static List<Subject> getCorollarySubjects(String code) {
        List<Subject> result = new ArrayList<>();
        if (code == null) return result;
        String kw = code.trim().toUpperCase();
        for (Subject s : SUBJECTS) {
            if (s.getPreRequisite() != null) {
                String[] parts = s.getPreRequisite().split("[,;]");
                for (String p : parts) {
                    if (p.trim().equalsIgnoreCase(kw)) {
                        result.add(s);
                        break;
                    }
                }
            }
        }
        return result;
    }

    public static List<Subject> getAll() { return Collections.unmodifiableList(SUBJECTS); }
}
