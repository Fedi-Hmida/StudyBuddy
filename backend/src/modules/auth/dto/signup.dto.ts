import {
    IsEmail,
    IsEnum,
    IsOptional,
    IsString,
    Matches,
    MinLength,
} from 'class-validator';

export class SignUpDto {
  @IsString()
  @MinLength(2, { message: 'Name must be at least 2 characters long' })
  name: string;

  @IsEmail({}, { message: 'Invalid email format' })
  email: string;

  @IsString()
  @MinLength(8, { message: 'Password must be at least 8 characters long' })
  @Matches(/^(?=.*[A-Z])(?=.*[0-9])/, {
    message: 'Password must contain at least one uppercase letter and one number',
  })
  password: string;

  @IsEnum(['student', 'parent'], {
    message: 'Role must be either student or parent',
  })
  role: string;

  @IsOptional()
  @IsString()
  grade?: string;
}
