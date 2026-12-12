package Palace
{
   import cfg.Global;
   import control.AbsSceneManager;
   import data.GameData;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import net.LearnSkillSend;
   import uiComponent.button.F_button;
   import uiComponent.window.F_refreshWindow;
   
   public class SoulPalacePanel extends F_refreshWindow
   {
      
      private static const OPEN_LEVEL:Array = [0,0,0,30,40,50];
      
      private var filter:Array = [new GlowFilter(16766720,0.4,10,10,6,1,true)];
      
      private var m_enableList:Array;
      
      private var m_bottle:MovieClip;
      
      private var m_data:Array;
      
      public function SoulPalacePanel()
      {
         super();
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         this.moveable = false;
         isExclusive = true;
         exclusiveType = EXCLUSIVE_NEEDMAIN;
         layer = AbsSceneManager.LAYER_MODULE;
         m_pageClass = [SoulPalaceSubPanel,SoulPalaceSubPanel,SoulPalaceSubPanel,SoulPalaceSubPanel,SoulPalaceSubPanel,SoulPalaceSubPanel,SoulPalaceSubPanel,SoulPalaceSubPanel];
         m_pageNames = ["CatchSoul","SoulLevelUp","LearnSkill","SoulForce","Orbment","WeaponGhost","MentalMethod","QiHun"];
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_SoulPalaceView") as MovieClip;
         this.m_enableList = [];
         var _loc1_:int = 0;
         while(_loc1_ < m_pageNames.length)
         {
            this.m_enableList.push(m_mainView["fla_mcEnable_" + m_pageNames[_loc1_]] as MovieClip);
            _loc1_++;
         }
         this.m_bottle = m_mainView["fla_button1"];
         this.m_bottle.visible = false;
         super.createChildren();
      }
      
      override protected function addInit() : void
      {
         var _loc1_:F_button = null;
         this.resetEnableStatus();
         super.addInit();
         for each(_loc1_ in m_tabBar.buttons)
         {
            _loc1_.addEventListener(MouseEvent.MOUSE_OVER,this.onOverBtn);
            _loc1_.addEventListener(MouseEvent.CLICK,this.onClickBtn);
         }
         Global.g_LocalEvents.addEventListener(LocalEvent.MAX_SOUL_LEVEL_CHANGE,this.onMaxLevelChange);
         Global.g_LocalEvents.addEventListener(LocalEvent.UPDATE_PACKBACK_NUM,this.onUpdate);
         this.m_bottle.addEventListener(MouseEvent.CLICK,this.onBottleClick);
         this.m_bottle.addEventListener(MouseEvent.MOUSE_OVER,this.onMouseOver);
         this.m_bottle.addEventListener(MouseEvent.MOUSE_OUT,this.onMouseOut);
         Global.g_LocalEvents.addEventListener(LocalEvent.DRIG_BOTTLE,this.onUpdateButton);
         LearnSkillSend.requestDrigtBottleData();
      }
      
      override protected function removeInit() : void
      {
         var _loc1_:F_button = null;
         super.removeInit();
         for each(_loc1_ in m_tabBar.buttons)
         {
            _loc1_.removeEventListener(MouseEvent.MOUSE_OVER,this.onOverBtn);
            _loc1_.removeEventListener(MouseEvent.CLICK,this.onClickBtn);
         }
         Global.g_LocalEvents.removeEventListener(LocalEvent.MAX_SOUL_LEVEL_CHANGE,this.onMaxLevelChange);
         Global.g_LocalEvents.removeEventListener(LocalEvent.UPDATE_PACKBACK_NUM,this.onUpdate);
         this.m_bottle.removeEventListener(MouseEvent.CLICK,this.onBottleClick);
         this.m_bottle.removeEventListener(MouseEvent.MOUSE_OVER,this.onMouseOver);
         this.m_bottle.removeEventListener(MouseEvent.MOUSE_OUT,this.onMouseOut);
      }
      
      private function onBottleClick(param1:MouseEvent) : void
      {
         Global.g_LocalEvents.dispatchEvent(new LocalEvent(LocalEvent.DRIG_BOTTLE_OPEN,this.m_data));
      }
      
      private function onUpdateButton(param1:LocalEvent) : void
      {
         var _loc2_:Array = param1.Parameter;
         if(_loc2_[0] == 4)
         {
            this.m_data = _loc2_;
            this.m_bottle.visible = _loc2_[2] == 0;
         }
      }
      
      private function onUpdate(param1:LocalEvent) : void
      {
         this.refreshPage(m_curPage);
      }
      
      private function onMaxLevelChange(param1:LocalEvent) : void
      {
         this.resetEnableStatus();
      }
      
      private function resetEnableStatus() : void
      {
         var _loc3_:MovieClip = null;
         var _loc1_:int = int(GameData.me.maxSoulLevel);
         var _loc2_:int = 0;
         while(_loc2_ < this.m_enableList.length)
         {
            _loc3_ = this.m_enableList[_loc2_];
            if(_loc3_)
            {
               if(_loc1_ >= OPEN_LEVEL[_loc2_])
               {
                  _loc3_.visible = false;
                  m_tabBar.setButtonEnable(_loc2_ + 1,true);
               }
               else
               {
                  _loc3_.visible = true;
                  m_tabBar.setButtonEnable(_loc2_ + 1,false);
               }
            }
            _loc2_++;
         }
      }
      
      private function onOverBtn(param1:MouseEvent) : void
      {
         var _loc2_:F_button = param1.target as F_button;
         m_tabBar.selectIndex = _loc2_.index;
      }
      
      private function onClickBtn(param1:MouseEvent) : void
      {
         var _loc2_:F_button = param1.target as F_button;
         sj_soulPalace.openSubPanel(_loc2_.index);
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         this.m_bottle.filters = this.filter;
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         this.m_bottle.filters = null;
      }
   }
}

