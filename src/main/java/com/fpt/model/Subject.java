package com.fpt.model;

public class Subject {
    private int syllabusId;
    private String subjectCode;
    private String subjectNameVi;
    private String subjectNameEn;
    private String syllabusName;
    private int noCredit;
    private String degreeLevel;
    private String timeAllocation;
    private String preRequisite;
    private String description;
    private String studentTasks;
    private String tools;
    private int scoringScale;
    private String decisionNo;
    private boolean isApproved;
    private String note;
    private int minAvgMarkToPass;
    private boolean isActive;

    public Subject(int syllabusId, String subjectCode, String subjectNameVi,
                   String subjectNameEn, String syllabusName, int noCredit,
                   String degreeLevel, String timeAllocation, String preRequisite,
                   String description, String studentTasks, String tools,
                   int scoringScale, String decisionNo, boolean isApproved,
                   String note, int minAvgMarkToPass, boolean isActive) {
        this.syllabusId    = syllabusId;
        this.subjectCode   = subjectCode;
        this.subjectNameVi = subjectNameVi;
        this.subjectNameEn = subjectNameEn;
        this.syllabusName  = syllabusName;
        this.noCredit      = noCredit;
        this.degreeLevel   = degreeLevel;
        this.timeAllocation = timeAllocation;
        this.preRequisite  = preRequisite;
        this.description   = description;
        this.studentTasks  = studentTasks;
        this.tools         = tools;
        this.scoringScale  = scoringScale;
        this.decisionNo    = decisionNo;
        this.isApproved    = isApproved;
        this.note          = note;
        this.minAvgMarkToPass = minAvgMarkToPass;
        this.isActive      = isActive;
    }

    // Getters
    public int getSyllabusId()        { return syllabusId; }
    public String getSubjectCode()    { return subjectCode; }
    public String getSubjectNameVi()  { return subjectNameVi; }
    public String getSubjectNameEn()  { return subjectNameEn; }
    public String getSyllabusName()   { return syllabusName; }
    public int getNoCredit()          { return noCredit; }
    public String getDegreeLevel()    { return degreeLevel; }
    public String getTimeAllocation() { return timeAllocation; }
    public String getPreRequisite()   { return preRequisite; }
    public String getDescription()    { return description; }
    public String getStudentTasks()   { return studentTasks; }
    public String getTools()          { return tools; }
    public int getScoringScale()      { return scoringScale; }
    public String getDecisionNo()     { return decisionNo; }
    public boolean isApproved()       { return isApproved; }
    public String getNote()           { return note; }
    public int getMinAvgMarkToPass()  { return minAvgMarkToPass; }
    public boolean isActive()         { return isActive; }
}
