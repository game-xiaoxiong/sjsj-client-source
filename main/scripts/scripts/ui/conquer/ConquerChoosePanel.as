package ui.conquer
{
   import control.conquer.ConquerControl;
   import data.GameData;
   import data.passData.PassData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.commonComponent.CommonWindow;
   import uiComponent.grid.F_absGrid;
   
   public class ConquerChoosePanel extends CommonWindow
   {
      
      private var m_btnNormal:SimpleButton;
      
      private var m_btnHero:SimpleButton;
      
      private var m_gridNormalVector:Vector.<F_absGrid>;
      
      private var m_gridHeroVector:Vector.<F_absGrid>;
      
      private var m_txtNormal:TextField;
      
      private var m_txtHero:TextField;
      
      public function ConquerChoosePanel(param1:MovieClip = null)
      {
         super(param1);
         this.closeByEsc = false;
      }
      
      override protected function abs_addInit() : void
      {
         super.abs_addInit();
         m_btnHero.addEventListener("click",onHeroClick);
         m_btnNormal.addEventListener("click",onNormalClick);
      }
      
      private function onNormalClick(param1:MouseEvent) : void
      {
         ConquerControl.getInstance().openPanel(false,true,1);
      }
      
      private function onHeroClick(param1:MouseEvent) : void
      {
         ConquerControl.getInstance().openPanel(false,true,2);
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_btnHero = m_mainView["fla_btnHero"];
         m_btnNormal = m_mainView["fla_btnNormal"];
         m_txtHero = m_mainView["fla_txtHeroLeft"];
         m_txtNormal = m_mainView["fla_txtNormalLeft"];
         m_gridNormalVector = new Vector.<F_absGrid>();
         m_gridHeroVector = new Vector.<F_absGrid>();
         _loc1_ = 1;
         while(_loc1_ <= 4)
         {
            if(_loc1_ < 4)
            {
               m_gridNormalVector.push(new F_absGrid(_loc1_,m_mainView["fla_gridNormal" + _loc1_]));
               m_gridHeroVector.push(new F_absGrid(_loc1_,m_mainView["fla_gridHero" + _loc1_]));
            }
            _loc1_++;
         }
         setInformation(900001,m_gridNormalVector,m_txtNormal);
         setInformation(910001,m_gridHeroVector,m_txtHero);
      }
      
      private function setInformation(param1:int, param2:Vector.<F_absGrid>, param3:TextField) : void
      {
         var _loc7_:int = 0;
         var _loc9_:PropBaseData = null;
         var _loc6_:int = 0;
         var _loc4_:int = int(GameData.g_comPassList.getPassComCount(param1));
         var _loc8_:PassData = GameData.g_passKeyBox.getValue(param1);
         var _loc5_:Array = _loc8_.showRewardItem.split(",");
         _loc7_ = 0;
         while(_loc7_ < _loc5_.length)
         {
            _loc9_ = GameData.g_propList.getProp(int(_loc5_[_loc7_]));
            param2[_loc7_].addOrUpdateIcon(_loc9_);
            _loc7_++;
         }
         if(param1 == 910001 && (GameData.me.vipStatus == 1 || GameData.me.vipStatus == 3))
         {
            _loc6_ = _loc8_.cycleCount + 1 - _loc4_;
         }
         else
         {
            _loc6_ = _loc8_.cycleCount - _loc4_;
         }
         if(_loc6_ < 0)
         {
            _loc6_ = 0;
         }
         if(param3)
         {
            param3.text = _loc6_.toString();
         }
         if(param1 == 910001 && (GameData.me.vipStatus == 1 || GameData.me.vipStatus == 3))
         {
            param3.appendText("/" + (_loc8_.cycleCount + 1).toString());
         }
         else
         {
            param3.appendText("/" + _loc8_.cycleCount);
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "ConquerResource";
         mainViewClass = "ConquerResource_ChoosePanel_Mc";
         exclusiveType = 1;
      }
      
      override protected function abs_removeInit() : void
      {
         super.abs_removeInit();
         m_btnHero.removeEventListener("click",onHeroClick);
         m_btnNormal.removeEventListener("click",onNormalClick);
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         setInformation(900001,m_gridNormalVector,m_txtNormal);
         setInformation(910001,m_gridHeroVector,m_txtHero);
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         setInformation(900001,m_gridNormalVector,m_txtNormal);
         setInformation(910001,m_gridHeroVector,m_txtHero);
      }
   }
}

