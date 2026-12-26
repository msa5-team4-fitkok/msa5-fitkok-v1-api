package com.fitkok.v1.global.security.jwt;

import lombok.Builder;

@Builder
public record JwtPayloadDTO(
    Long userId,
    String role
) {}
