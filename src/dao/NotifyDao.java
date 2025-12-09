package dao;

import domain.Notify;

import java.util.List;

public interface NotifyDao {
    void add(Notify notify);

    void update(Notify notify);

    List<Notify> findAllNotify();

    void deleteNotifyById(String notifyid);

    Notify findById(String id);

    List<Notify> findNotify();
}
