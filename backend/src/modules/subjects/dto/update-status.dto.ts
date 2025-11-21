import { IsEnum, IsNotEmpty } from 'class-validator';

export class UpdateStatusDto {
  @IsEnum(['todo', 'doing', 'done'])
  @IsNotEmpty()
  status: string;
}
