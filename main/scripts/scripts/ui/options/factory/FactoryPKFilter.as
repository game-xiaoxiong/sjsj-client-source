package ui.options.factory
{
   import data.IroleData;
   import flash.utils.Dictionary;
   import ui.options.IFilter;
   import ui.options.pk.FilterPKBlacklist;
   import ui.options.pk.FilterPKChat;
   import ui.options.pk.FilterPKEnemy;
   import ui.options.pk.FilterPKFriend;
   import ui.options.pk.FilterPKMeNormal;
   import ui.options.pk.FilterPKMemberNormal;
   import ui.options.pk.FilterPKMessage;
   import ui.options.pk.FilterPKOther;
   import ui.options.pk.FilterPKWaiting;
   
   public class FactoryPKFilter implements IFilter
   {
      
      private var m_filter:IFilter;
      
      private var m_region:uint = 0;
      
      public function FactoryPKFilter(param1:uint = 0)
      {
         super();
         this.m_region = param1;
      }
      
      public function getFilterItems(param1:Dictionary, param2:IroleData) : Array
      {
         switch(int(this.m_region) - 1)
         {
            case 0:
               this.m_filter = new FilterPKMeNormal();
               break;
            case 1:
               this.m_filter = new FilterPKMemberNormal();
               break;
            case 2:
               m_filter = new FilterPKOther();
               break;
            case 3:
               m_filter = new FilterPKChat();
               break;
            case 4:
               m_filter = new FilterPKFriend();
               break;
            case 5:
               m_filter = new FilterPKEnemy();
               break;
            case 6:
               m_filter = new FilterPKBlacklist();
               break;
            case 7:
               m_filter = new FilterPKWaiting();
               break;
            case 9:
               m_filter = new FilterPKMessage();
         }
         if(m_filter)
         {
            return m_filter.getFilterItems(param1,param2);
         }
         return null;
      }
   }
}

