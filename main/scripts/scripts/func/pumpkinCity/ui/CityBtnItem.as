package func.pumpkinCity.ui
{
   import control.room.PK2Control;
   import cookie.CacheData;
   import flash.display.SimpleButton;
   import flash.events.EventDispatcher;
   import flash.events.MouseEvent;
   import func.pumpkinCity.PumpkinCityModule;
   import newFunc.dailyQuestioning.DailyQuestioningControl;
   import ui.adventure.AdventureMapContorl;
   import ui.story.NewStoryModule;
   import uiComponent.button.F_button;
   
   public class CityBtnItem extends EventDispatcher
   {
      
      public static const BTN_PUMPKIN:int = 1;
      
      public static const BTN_STARSUIT:int = 3;
      
      public static const BTN_EATOREATEN:int = 4;
      
      public static const BTN_YUJI:int = 5;
      
      public static const BTN_EXCHANGE:int = 2;
      
      public static const BTN_TWOVS:int = 7;
      
      public static const BTN_KILLHUNTER:int = 8;
      
      private var m_content:F_button;
      
      private var m_index:int;
      
      public function CityBtnItem(param1:SimpleButton, param2:int)
      {
         super();
         m_content = new F_button(param1);
         m_content.addEventListener("click",onItemClick);
         m_content.addEventListener("mouseOver",onMouseOver);
         m_content.addEventListener("mouseOut",onMouseOut);
         m_index = param2;
      }
      
      public function setEnabled(param1:Boolean) : void
      {
         m_content.enabled = param1;
      }
      
      protected function onMouseOut(param1:MouseEvent) : void
      {
         dispatchEvent(param1);
      }
      
      protected function onMouseOver(param1:MouseEvent) : void
      {
         dispatchEvent(param1);
      }
      
      protected function onItemClick(param1:MouseEvent) : void
      {
         switch(m_index - 1)
         {
            case 0:
               if(PumpkinCityModule.getInstance().checkShow(160721))
               {
                  NewStoryModule.getInstance().startStory(160721);
                  CacheData.getInstance().setCacheNewStory("NEWSTORYARRAY",160721);
               }
               DailyQuestioningControl.getInstance().openPanel();
               break;
            case 1:
               PumpkinCityModule.getInstance().openExchangePanel();
               break;
            case 2:
               AdventureMapContorl.getInstance().openToPass(160741);
               break;
            case 3:
               AdventureMapContorl.getInstance().openToPass(160751);
               break;
            case 4:
               AdventureMapContorl.getInstance().openToPass(160731);
               break;
            case 6:
               PK2Control.getInstance().openPK2RoomList();
               break;
            case 7:
               PumpkinCityModule.getInstance().openToPass();
         }
      }
   }
}

