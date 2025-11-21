export interface UserInterface {
  _id: string;
  name: string;
  email: string;
  role: string;
  grade?: string;
  parentId?: string;
  children?: string[];
  isVerified: boolean;
  profilePicture?: string;
  createdAt: Date;
  updatedAt: Date;
}
