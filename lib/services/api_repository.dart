import '../models/campaign.dart';
import '../models/client.dart';
import '../models/lead.dart';
import '../models/note.dart';

class ApiRepository {
  const ApiRepository();

  List<Client> parseClients(List<dynamic> data) {
    return data
        .whereType<Map<String, dynamic>>()
        .map(Client.fromJson)
        .toList();
  }

  List<Lead> parseLeads(List<dynamic> data) {
    return data
        .whereType<Map<String, dynamic>>()
        .map(Lead.fromJson)
        .toList();
  }

  List<Campaign> parseCampaigns(List<dynamic> data) {
    return data
        .whereType<Map<String, dynamic>>()
        .map(Campaign.fromJson)
        .toList();
  }

  List<Note> parseNotes(List<dynamic> data) {
    return data
        .whereType<Map<String, dynamic>>()
        .map(Note.fromJson)
        .toList();
  }
}
