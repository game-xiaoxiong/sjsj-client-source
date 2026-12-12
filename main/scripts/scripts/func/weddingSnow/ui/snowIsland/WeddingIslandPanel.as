package func.weddingSnow.ui.snowIsland
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import func.clientClue.protocal.ClientClueSend;
   import func.kingdom.KingdomModule;
   import func.soulChangePanel.SoulChangePanelControl;
   import func.weddingSnow.WeddingSnowControl;
   import func.weddingSnow.protocal.WeddingIslandSend;
   import module.ModuleManager;
   import module.StaticModule;
   import net.protocol.kingdom.KingdomSend;
   import ui.commonComponent.CommonSnowEffect;
   import ui.commonComponent.CommonWindow;
   import uiComponent.button.F_button;
   
   public class WeddingIslandPanel extends CommonWindow
   {
      
      private var m_mcClue:WeddingIslandClue;
      
      private var m_mcEffectHolder:MovieClip;
      
      private var m_snowEffect:CommonSnowEffect;
      
      private var m_isLandPointVec:Vector.<WeddingIslandPoint> = new Vector.<WeddingIslandPoint>();
      
      public function WeddingIslandPanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override public function set visible(param1:Boolean) : void
      {
         super.visible = param1;
         if(param1)
         {
            if(this.m_loadCompleted && m_snowEffect)
            {
               m_snowEffect.start();
            }
         }
         else if(!param1)
         {
            if(this.m_loadCompleted && m_snowEffect)
            {
               m_snowEffect.stop();
            }
         }
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc3_:int = 0;
         var _loc5_:int = 0;
         var _loc4_:F_button = null;
         super.abs_initChildrenName();
         _loc3_ = 1;
         while(_loc3_ <= 8)
         {
            m_isLandPointVec.push(new WeddingIslandPoint(m_mainView["fla_mc" + _loc3_],this,_loc3_));
            m_isLandPointVec[_loc3_ - 1].addEventListener("click",onPointClick);
            _loc3_++;
         }
         m_mcEffectHolder = m_mainView["fla_mcEffectHolder"];
         m_mcEffectHolder.mouseChildren = false;
         m_mcEffectHolder.mouseEnabled = false;
         m_snowEffect = new CommonSnowEffect();
         m_mcEffectHolder.addChild(m_snowEffect);
         m_mcClue = new WeddingIslandClue(m_mainView["fla_mcClue"],this,0);
         var _loc1_:MovieClip = m_mainView["fla_btnPanel"] as MovieClip;
         var _loc2_:Array = ["fla_ButtonSoul","fla_ButtonPackage","fla_ButtonSkill"];
         _loc5_ = 0;
         while(_loc5_ < _loc2_.length)
         {
            _loc4_ = new F_button(_loc1_[_loc2_[_loc5_]] as SimpleButton);
            _loc4_.index = _loc5_ + 1;
            _loc4_.addEventListener("click",onClickButton);
            _loc5_++;
         }
      }
      
      protected function onClickButton(param1:Event) : void
      {
         var _loc2_:F_button = param1.target as F_button;
         switch(int(_loc2_.index) - 1)
         {
            case 0:
               SoulChangePanelControl.getInstance().openPanel();
               break;
            case 1:
               StaticModule.BackPackModule.openOrClosePanel();
               break;
            case 2:
               ModuleManager.getInstance().openPanel(StaticModule.name_SkillLearn);
         }
      }
      
      private function onPointClick(param1:MouseEvent) : void
      {
         var _loc2_:int = m_isLandPointVec.indexOf(WeddingIslandPoint(param1.currentTarget)) + 1;
         WeddingSnowControl.getInstance().clickFunc(_loc2_);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "SnowIsland";
         mainViewClass = "SnowIsland_Mainview_Mc";
         layer = 7;
         exclusiveType = 1;
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenHide() : void
      {
         super.updateWhenHide();
         m_snowEffect.stop();
         KingdomModule.getInstance().updateFriendPanel();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         m_snowEffect.start();
         WeddingIslandSend.request_catch_data();
         KingdomSend.requestMoonCakeData();
         ClientClueSend.request_clue_data();
      }
   }
}

