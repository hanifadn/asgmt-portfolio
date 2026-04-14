@web
Feature: Job Listing

    Scenario: Refine job listings by specifying the location as "Bandung"
        Given I am on the jobs.staffinc.co home page
        When I select "Kota Bandung" as Preferensi Kerja
        Then I should see all job listings located in "Bandung"
