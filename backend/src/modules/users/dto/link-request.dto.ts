import { IsEmail, IsNotEmpty } from 'class-validator';

export class LinkRequestDto {
  @IsEmail({}, { message: 'Invalid email format' })
  @IsNotEmpty()
  parentEmail: string;
}
