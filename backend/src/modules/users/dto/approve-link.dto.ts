import { IsNotEmpty, IsString } from 'class-validator';

export class ApproveLinkDto {
  @IsString()
  @IsNotEmpty()
  requestCode: string;
}
