package func.kingdom.ui.building.wall
{
   import cfg.Global;
   import control.RenderControl;
   import control.data.DataActionControl;
   import data.PlayerData;
   import data.propData.PropBaseData;
   import data.soulAttrCalculater.SoulAttrCalculater;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import func.kingdom.data.KingdomDataControl;
   import func.kingdom.data.WallBuildingData;
   import func.kingdom.protocal.KingdomWallSend;
   import func.kingdom.ui.building.camp.SoulBackPack;
   import render.role.Player4Story;
   import ui.commonComponent.CommonSubUI;
   import ui.prompt.PromptControl;
   import uiComponent.text.F_label;
   import wx.core.UIComponent;
   
   public class WallSetSoul extends CommonSubUI
   {
      
      private var m_backPack:SoulBackPack;
      
      private var m_playerData4Story:PlayerData;
      
      private var m_playerImage:Player4Story;
      
      private var m_mcSoulContainer:MovieClip;
      
      private var m_attrVect:Vector.<F_label>;
      
      private var m_combatEff:F_label;
      
      private var m_curSoul:PropBaseData;
      
      private var m_btnConfirm:SimpleButton;
      
      private var m_wallData:WallBuildingData;
      
      public function WallSetSoul(param1:DisplayObjectContainer, param2:UIComponent, param3:int)
      {
         super(param1,param2,param3);
      }
      
      public function set curSoul(param1:PropBaseData) : void
      {
         m_curSoul = param1;
      }
      
      public function removePlayerImage() : void
      {
         updatePlayerSoul(0,0);
      }
      
      private function updatePlayerSoul(param1:int, param2:int) : void
      {
         if(m_playerData4Story == null)
         {
            m_playerData4Story = new PlayerData();
            m_playerData4Story.panelDir = -1;
         }
         if(m_playerImage == null)
         {
            m_playerImage = new Player4Story(Global.g_ResourcesManager,DataActionControl.getInstance(),RenderControl.getInstance());
            m_playerImage.showName = false;
            m_mcSoulContainer.addChild(m_playerImage);
         }
         if(param1 == 0)
         {
            m_playerImage.visible = false;
            RenderControl.getInstance().removeItem(m_playerImage);
         }
         else
         {
            m_playerImage.visible = true;
            RenderControl.getInstance().removeItem(m_playerImage);
            RenderControl.getInstance().addItem(m_playerImage);
         }
         m_playerData4Story.actID = 1;
         m_playerData4Story.name = "";
         m_playerData4Story.soulID = param1;
         m_playerData4Story.classID = param1;
         m_playerData4Story.level = param2;
         m_playerImage.reset(m_playerData4Story);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_backPack = new SoulBackPack(m_content["fla_mcSoulBackPack"],m_parentPanel,0);
         m_mcSoulContainer = m_content["fla_mcContainer"];
         m_combatEff = new F_label(m_content["fla_textCombatEff"]);
         m_attrVect = new Vector.<F_label>();
         m_attrVect.push(new F_label(m_content["fla_textSoulHp"]));
         m_attrVect.push(new F_label(m_content["fla_textSoulMp"]));
         m_attrVect.push(new F_label(m_content["fla_textAtk"]));
         m_attrVect.push(new F_label(m_content["fla_textDef"]));
         m_attrVect.push(new F_label(m_content["fla_textCritival"]));
         m_attrVect.push(new F_label(m_content["fla_textParry"]));
         m_attrVect.push(new F_label(m_content["fla_textTen"]));
         m_attrVect.push(new F_label(m_content["fla_textHit"]));
         m_parentPanel.addEventListener("SoulClick",onSoulClick);
         m_btnConfirm = m_content["fla_btnSaveSoul"];
         m_btnConfirm.addEventListener("click",onSetSoulClick);
         m_wallData = KingdomDataControl.getInstance().getBuildingData(6) as WallBuildingData;
      }
      
      private function onSetSoulClick(param1:MouseEvent) : void
      {
         m_wallData.curSoul = m_curSoul;
         if(m_wallData.curSoul)
         {
            KingdomWallSend.request_unify_expedition_set_wall_soul(m_wallData.curSoul.specId);
            (m_parentPanel as KingdomWallSettingPanel).afterSetSoul();
         }
         else
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("请选择驻守的武魂");
         }
      }
      
      private function onSoulClick(param1:Event) : void
      {
         m_curSoul = m_backPack.curSoul;
         abs_update();
      }
      
      override public function abs_update() : void
      {
         var _loc1_:int = 0;
         super.abs_update();
         if(m_curSoul)
         {
            updatePlayerSoul(m_curSoul.itemId,m_curSoul.soulBallLv);
            SoulAttrCalculater.getInstance().calcAttr(m_curSoul);
            _loc1_ = 0;
            while(_loc1_ <= 7)
            {
               m_attrVect[_loc1_].text = String(SoulAttrCalculater.getInstance().getFinalAttr(_loc1_));
               _loc1_++;
            }
            m_combatEff.text = SoulAttrCalculater.getInstance().combat.toString();
         }
         else
         {
            _loc1_ = 0;
            while(_loc1_ <= 7)
            {
               m_attrVect[_loc1_].text = "";
               _loc1_++;
            }
            m_combatEff.text = "请点击右边选择驻守武魂";
            updatePlayerSoul(0,0);
         }
         m_backPack.upItemList();
      }
   }
}

