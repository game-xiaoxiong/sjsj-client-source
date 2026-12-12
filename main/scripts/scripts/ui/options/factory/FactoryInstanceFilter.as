package ui.options.factory
{
   import data.IroleData;
   import flash.utils.Dictionary;
   import ui.options.IFilter;
   import ui.options.instance.FilterInstanceBlacklist;
   import ui.options.instance.FilterInstanceChat;
   import ui.options.instance.FilterInstanceEnemy;
   import ui.options.instance.FilterInstanceFriend;
   import ui.options.instance.FilterInstanceMeNormal;
   import ui.options.instance.FilterInstanceMemberNormal;
   import ui.options.instance.FilterInstanceMessage;
   import ui.options.instance.FilterInstanceOther;
   import ui.options.instance.FilterInstanceWaiting;
   
   public class FactoryInstanceFilter implements IFilter
   {
      
      private var m_filter:IFilter;
      
      private var m_region:uint = 0;
      
      public function FactoryInstanceFilter(param1:uint = 0)
      {
         super();
         m_region = param1;
      }
      
      public function getFilterItems(param1:Dictionary, param2:IroleData) : Array
      {
         switch(int(this.m_region) - 1)
         {
            case 0:
               m_filter = new FilterInstanceMeNormal();
               break;
            case 1:
               m_filter = new FilterInstanceMemberNormal();
               break;
            case 2:
               m_filter = new FilterInstanceOther();
               break;
            case 3:
               m_filter = new FilterInstanceChat();
               break;
            case 4:
               m_filter = new FilterInstanceFriend();
               break;
            case 5:
               m_filter = new FilterInstanceEnemy();
               break;
            case 6:
               m_filter = new FilterInstanceBlacklist();
               break;
            case 7:
               m_filter = new FilterInstanceWaiting();
               break;
            case 9:
               m_filter = new FilterInstanceMessage();
         }
         if(m_filter)
         {
            return m_filter.getFilterItems(param1,param2);
         }
         return null;
      }
   }
}

