package org.fr.dto;

import lombok.Builder;
import org.fr.model.TimeEntry;

import java.time.LocalDateTime;
import java.time.ZoneId;
import java.util.UUID;

@Builder
public record TimeEntryResponse(
        UUID id,
        UUID categoryId,
        String title,
        LocalDateTime startDate,
        LocalDateTime endDate,
        UUID productivityLevelId,
        String note,
        LocalDateTime createdAt
) {
    private static final ZoneId DEFAULT_ZONE = ZoneId.of("America/Sao_Paulo");

    public static TimeEntryResponse from(TimeEntry timeEntry) {
        return new TimeEntryResponse(
                timeEntry.getId(),
                timeEntry.getCategory().getId(),
                timeEntry.getTitle(),
                timeEntry.getStartDate().atZoneSameInstant(DEFAULT_ZONE).toLocalDateTime(),
                timeEntry.getEndDate().atZoneSameInstant(DEFAULT_ZONE).toLocalDateTime(),
                timeEntry.getProductivityLevel() == null ? null : timeEntry.getProductivityLevel().getId(),
                timeEntry.getNote(),
                timeEntry.getCreatedAt() == null ? null : timeEntry.getCreatedAt().atZoneSameInstant(DEFAULT_ZONE).toLocalDateTime()
        );
    }
}
