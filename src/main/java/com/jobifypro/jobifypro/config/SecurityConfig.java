package com.jobifypro.jobifypro.config;

import com.jobifypro.jobifypro.service.CustomUserDetailsService;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.security.authentication.dao.DaoAuthenticationProvider;
import org.springframework.security.config.annotation.web.builders.HttpSecurity;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.security.web.SecurityFilterChain;

@Configuration
public class SecurityConfig {

    private final CustomUserDetailsService userDetailsService;

    public SecurityConfig(CustomUserDetailsService uds) {
        this.userDetailsService = uds;
    }

    @Bean
    public BCryptPasswordEncoder passwordEncoder() {
        return new BCryptPasswordEncoder();
    }

    @Bean
    public DaoAuthenticationProvider authProvider() {
        DaoAuthenticationProvider p = new DaoAuthenticationProvider();
        p.setUserDetailsService(userDetailsService);
        p.setPasswordEncoder(passwordEncoder());
        return p;
    }

    /**
     * SecurityFilterChain:
     * - permitAll() for login/register/static/h2-console
     * - anyRequest().authenticated() for everything else
     * - formLogin uses custom /login page and a single defaultSuccessUrl (/dashboard) to avoid redirect loops
     */
    @Bean
    public SecurityFilterChain filterChain(HttpSecurity http) throws Exception {
        http
            // Keep CSRF enabled in production. If you need to debug locally for form posts, you can temporarily disable.
            .csrf(csrf -> csrf.disable()) // disable only if you understand the implications; enable for production

            .authorizeHttpRequests(auth -> auth
                .requestMatchers(
                    "/", "/index", "/home",
                    "/login", "/register", "/saveUser",
                    "/css/**", "/js/**", "/images/**", "/webjars/**",
                    "/static/**", // static resources
                    "/h2-console/**", // if you use H2 console
                    "/WEB-INF/**" // JSP internal paths - prevent redirect loop on JSP views
                ).permitAll()
                .requestMatchers("/admin/**").hasRole("ADMIN")
                .requestMatchers("/recruiter/**").hasAnyRole("ADMIN", "RECRUITER")
                .requestMatchers("/user/**").authenticated()
                .requestMatchers("/jobs/**").permitAll() // Allow browsing jobs without auth
                .requestMatchers("/applications/apply/**").authenticated() // Only authenticated users can apply
                .anyRequest().authenticated()
            )

            .formLogin(form -> form
                .loginPage("/login")                // custom login page mapping
                .loginProcessingUrl("/perform_login") // handle form action from custom login.jsp
                .permitAll()
                .defaultSuccessUrl("/dashboard", true) // a single canonical landing after login
            )

            .logout(logout -> logout
                .logoutUrl("/logout")
                .logoutSuccessUrl("/login?logout")
                .invalidateHttpSession(true)
                .clearAuthentication(true)
                .permitAll()
            )

            // Allow H2 console frames (if used)
            .headers(headers -> headers.frameOptions().sameOrigin());

        http.authenticationProvider(authProvider());

        return http.build();
    }
}
