package func.ThirteenHours.TimeTravelCorridor
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.commonComponent.CommonWindow;
   import uiComponent.button.F_tabBar;
   import uiComponent.grid.F_absGrid;
   import wx.events.ItemClickEvent;
   
   public class TimeTravelShop extends CommonWindow
   {
      
      private var m_tabBar:F_tabBar;
      
      private var m_currentPage:int;
      
      private var m_mcIcon:F_absGrid;
      
      private var m_mc1:MovieClip;
      
      private var m_mc2:MovieClip;
      
      private var m_shopVec:Vector.<ShopItem>;
      
      private var m_soulVec:Vector.<AvatarItem>;
      
      private var m_txtTimeScore:TextField;
      
      private var m_btnHealth:SimpleButton;
      
      private var m_shopList:Array;
      
      public function TimeTravelShop()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc2_:int = 0;
         super.abs_initChildrenName();
         m_tabBar = new F_tabBar();
         m_tabBar.pushSimpleBtn(m_mainView["fla_btn1"]);
         m_tabBar.pushSimpleBtn(m_mainView["fla_btn2"]);
         m_tabBar.addEventListener("itemClick",onItemClick);
         m_currentPage = 1;
         m_mc1 = m_mainView["fla_mcPage1"];
         m_mc2 = m_mainView["fla_mcPage2"];
         m_shopVec = new Vector.<ShopItem>();
         m_soulVec = new Vector.<AvatarItem>();
         _loc2_ = 0;
         while(_loc2_ < 6)
         {
            if(_loc2_ < 4)
            {
               m_soulVec.push(new AvatarItem(m_mc2["fla_mcItem" + _loc2_],_loc2_,2));
            }
            m_shopVec.push(new ShopItem(m_mc1["fla_mcShopItem" + _loc2_],_loc2_ + 1));
            _loc2_++;
         }
         m_txtTimeScore = m_mainView["fla_txtTimeScore"];
         m_txtTimeScore.text = "0";
         m_btnHealth = m_mc2["fla_btnHealth"];
         m_btnHealth.addEventListener("click",onHealth);
         m_mcIcon = new F_absGrid(0,m_mainView["fla_mcIcon"]);
         var _loc1_:PropBaseData = GameData.g_propList.getProp(23002);
         m_mcIcon.addOrUpdateIcon(_loc1_);
      }
      
      private function onHealth(param1:MouseEvent) : void
      {
         TimeTravelCorridorSend.requsetRecoverSoulHP(TimeTravelCorridorControl.getInstance().m_soltId);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "TimeTravelCorridor";
         mainViewClass = "SJ_TimeTravelCorridor_Shop";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
         super.hide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         update();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         update();
      }
      
      private function onItemClick(param1:ItemClickEvent) : void
      {
         this.m_currentPage = this.m_tabBar.selectIndex;
         update();
      }
      
      public function update() : void
      {
         if(!m_mainView)
         {
            return;
         }
         this.m_tabBar.setSelectIndexWithoutDispatchEvent(m_currentPage);
         switch(m_currentPage - 1)
         {
            case 0:
               m_mc1.visible = true;
               m_mc2.visible = false;
               this.updateBuffView();
               break;
            case 1:
               m_mc1.visible = false;
               m_mc2.visible = true;
               this.updateSoulView();
         }
         m_txtTimeScore.text = TimeTravelCorridorControl.getInstance().m_timeScore;
      }
      
      private function updateBuffView() : void
      {
         var _loc1_:int = 0;
         m_shopList = TimeTravelCorridorControl.getInstance().m_shopList;
         _loc1_ = 0;
         while(_loc1_ < 6)
         {
            m_shopVec[_loc1_].update(m_shopList[_loc1_]);
            _loc1_++;
         }
      }
      
      private function updateSoulView() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            m_soulVec[_loc1_].update();
            _loc1_++;
         }
      }
      
      public function updateSelectEff() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            m_soulVec[_loc1_].clearSelectEff();
            _loc1_++;
         }
      }
   }
}

