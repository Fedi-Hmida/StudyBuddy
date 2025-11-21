export interface SubjectInterface {
  _id: string;
  studentId: string;
  name: string;
  description?: string;
  status: string;
  priority: string;
  deadline?: Date;
  estimatedHours: number;
  actualHours: number;
  notes: string;
  createdBy: string;
  lastModifiedBy?: string;
  createdAt: Date;
  updatedAt: Date;
}
