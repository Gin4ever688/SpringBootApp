package com.example.springbootapp.config;

import io.swagger.v3.oas.annotations.OpenAPIDefinition;
import io.swagger.v3.oas.annotations.enums.SecuritySchemeIn;
import io.swagger.v3.oas.annotations.enums.SecuritySchemeType;
import io.swagger.v3.oas.annotations.info.Info;
import io.swagger.v3.oas.annotations.security.SecurityRequirement;
import io.swagger.v3.oas.annotations.security.SecurityScheme;
import io.swagger.v3.oas.annotations.security.SecuritySchemes;

@OpenAPIDefinition(
        info = @Info(
                title = "SpringBootApp API",
                version = "1.0.0",
                description = "SpringBootApp backend API"
        ),
        security = @SecurityRequirement(name = "token")
)
@SecuritySchemes({
        @SecurityScheme(
                name = "token",
                type = SecuritySchemeType.APIKEY,
                in = SecuritySchemeIn.HEADER,
                paramName = "token",
                description = "Sa-Token, login first then fill in the token"
        )
})
public class OpenApiConfig {
}