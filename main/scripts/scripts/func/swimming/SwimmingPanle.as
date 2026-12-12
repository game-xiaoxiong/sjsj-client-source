package func.swimming
{
   import cfg.Global;
   import data.GameData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import func.mallActivity.MallMainViewControl;
   import uiComponent.button.F_button;
   import uiComponent.window.F_window;
   
   public class SwimmingPanle extends F_window
   {
      
      private var m_vecItems:Vector.<SwimmingItem>;
      
      private var m_bntGo:F_button;
      
      private var m_mcWoman:MovieClip;
      
      private var m_mcMan:MovieClip;
      
      public function SwimmingPanle(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         moveable = false;
         m_resourceList = ["SwimmingUI"];
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("Swimming_MainUI") as MovieClip;
         initPanel();
         super.createChildren();
         updateData();
      }
      
      override public function show() : void
      {
         super.show();
         if(!m_loadCompleted)
         {
            return;
         }
         updateData();
      }
      
      override public function hide() : void
      {
         super.hide();
         if(!m_loadCompleted)
         {
            return;
         }
      }
      
      private function initPanel() : void
      {
         var _loc1_:int = 0;
         m_vecItems = new Vector.<SwimmingItem>();
         _loc1_ = 0;
         while(_loc1_ < 8)
         {
            m_vecItems.push(new SwimmingItem(m_mainView["fla_mcTaskItem" + _loc1_],_loc1_ + 1));
            _loc1_++;
         }
         m_bntGo = new F_button(m_mainView["fla_btnGoTo"]);
         m_bntGo.addEventListener("click",onClick);
         m_mcWoman = m_mainView["fla_mcWoman"];
         m_mcMan = m_mainView["fla_mcMan"];
         m_mcWoman.visible = false;
         m_mcMan.visible = false;
         if(GameData.me.sex == 0)
         {
            m_mcWoman.visible = true;
         }
         else
         {
            m_mcMan.visible = true;
         }
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         this.hide();
         MallMainViewControl.getInstance().openToTab(3,3);
      }
      
      public function updateData() : void
      {
         if(m_vecItems == null)
         {
            return;
         }
         for each(var _loc1_:SwimmingItem in m_vecItems)
         {
            _loc1_.updateData();
         }
      }
   }
}

