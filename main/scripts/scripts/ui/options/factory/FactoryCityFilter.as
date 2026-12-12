package ui.options.factory
{
   import data.IroleData;
   import flash.utils.Dictionary;
   import ui.options.IFilter;
   import ui.options.city.FilterCityBlacklist;
   import ui.options.city.FilterCityChat;
   import ui.options.city.FilterCityEnemy;
   import ui.options.city.FilterCityFriend;
   import ui.options.city.FilterCityMeNormal;
   import ui.options.city.FilterCityMemberNormal;
   import ui.options.city.FilterCityMessage;
   import ui.options.city.FilterCityOther;
   import ui.options.city.FilterCityWaiting;
   import ui.options.godCamp.FilterGodCamp;
   
   public class FactoryCityFilter implements IFilter
   {
      
      private var m_filter:IFilter;
      
      private var m_region:uint = 0;
      
      public function FactoryCityFilter(param1:uint = 0)
      {
         super();
         m_region = param1;
      }
      
      public function getFilterItems(param1:Dictionary, param2:IroleData) : Array
      {
         switch(int(this.m_region) - 1)
         {
            case 0:
               m_filter = new FilterCityMeNormal();
               break;
            case 1:
               m_filter = new FilterCityMemberNormal();
               break;
            case 2:
               m_filter = new FilterCityOther();
               break;
            case 3:
               m_filter = new FilterCityChat();
               break;
            case 4:
               m_filter = new FilterCityFriend();
               break;
            case 5:
               m_filter = new FilterCityEnemy();
               break;
            case 6:
               m_filter = new FilterCityBlacklist();
               break;
            case 7:
               m_filter = new FilterCityWaiting();
               break;
            case 9:
               m_filter = new FilterCityMessage();
               break;
            case 10:
               m_filter = new FilterGodCamp();
         }
         if(m_filter)
         {
            return m_filter.getFilterItems(param1,param2);
         }
         return null;
      }
   }
}

