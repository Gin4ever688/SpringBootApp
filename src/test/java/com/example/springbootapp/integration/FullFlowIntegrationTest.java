package com.example.springbootapp.integration;

import org.junit.jupiter.api.*;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.setup.MockMvcBuilders;
import org.springframework.web.context.WebApplicationContext;

import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.*;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.*;

@SpringBootTest
@TestMethodOrder(MethodOrderer.OrderAnnotation.class)
class FullFlowIntegrationTest {

    @Autowired
    private WebApplicationContext wac;

    private MockMvc mockMvc;
    private static String token;

    @BeforeEach
    void setUp() {
        mockMvc = MockMvcBuilders.webAppContextSetup(wac).build();
    }

    @Test
    @Order(1)
    void register_shouldSucceed() throws Exception {
        mockMvc.perform(post("/auth/register")
                .contentType("application/json")
                .content("{\"username\":\"itest_int\",\"password\":\"test123\",\"realName\":\"Integration\"}"))
            .andExpect(status().isOk())
            .andExpect(jsonPath("$.code").value(200));
    }

    @Test
    @Order(2)
    void login_shouldReturnToken() throws Exception {
        var result = mockMvc.perform(post("/auth/login")
                .contentType("application/json")
                .content("{\"username\":\"itest_int\",\"password\":\"test123\"}"))
            .andExpect(status().isOk())
            .andExpect(jsonPath("$.code").value(200))
            .andReturn();
        String body = result.getResponse().getContentAsString();
        // simple JSON parse for token
        int dataIdx = body.indexOf("\"data\":\"") + 8;
        int endIdx = body.indexOf("\"", dataIdx);
        token = body.substring(dataIdx, endIdx);
        Assertions.assertNotNull(token);
    }

    @Test
    @Order(3)
    void protectedEndpoint_withToken_shouldSucceed() throws Exception {
        mockMvc.perform(get("/menu/nav").header("token", token))
            .andExpect(status().isOk())
            .andExpect(jsonPath("$.code").value(200));
    }

    @Test
    @Order(4)
    void protectedEndpoint_withoutToken_shouldFail() throws Exception {
        mockMvc.perform(get("/menu?page=1&size=1"))
            .andExpect(status().isOk())
            .andExpect(jsonPath("$.code").value(401));
    }
}