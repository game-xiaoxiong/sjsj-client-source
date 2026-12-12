package newFunc.thousandTower
{
   import cfg.Global;
   import cfg.constCFG;
   import control.data.DataSoulAvatarControl;
   import control.load.ResetBitmap;
   import data.GameData;
   import data.SoulAvatarData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import data.soul.SoulSlotXmlData;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import ui.soul.SoulControl;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   
   public class BattleSoulItem
   {
      
      private var m_content:MovieClip;
      
      private var m_slot:int;
      
      private var m_mcSoul:MovieClip;
      
      private var m_mcSoulBg:MovieClip;
      
      private var m_mcSoulWeapon:MovieClip;
      
      private var m_mcUpFlag:MovieClip;
      
      private var m_mcBattleFlag:MovieClip;
      
      private var m_battleSoul:MovieClip;
      
      private var m_soulAvatar:ResetBitmap;
      
      private var m_btnAddSoul:SimpleButton;
      
      private var m_nationIcon:ResetBitmap;
      
      private var m_mcNation:MovieClip;
      
      private var m_txtLvl:F_label;
      
      private var m_mcOver:MovieClip;
      
      private var m_soulData:SoulSlotData;
      
      private var m_avatarData:SoulAvatarData;
      
      private var m_initPosX:int;
      
      private var m_reload:Boolean;
      
      private var m_tip:F_itemTip;
      
      public function BattleSoulItem(param1:MovieClip, param2:int)
      {
         super();
         if(!param1)
         {
            throw new Error("房间中给的player是空的");
         }
         m_content = param1;
         m_initPosX = this.m_content.x;
         m_mcSoul = this.m_content["fla_mcSoul"];
         m_soulAvatar = new ResetBitmap();
         m_slot = param2;
         m_mcSoul.buttonMode = true;
         m_mcSoulBg = this.m_mcSoul["fla_mcSoulBg"];
         m_mcSoulBg.gotoAndStop(1);
         m_mcOver = m_mcSoul["fla_mcSoulOver"];
         m_mcOver.gotoAndStop(1);
         m_mcOver.visible = false;
         m_mcSoul.addEventListener("click",onSoulClick);
         m_mcSoul.addEventListener("mouseOut",onMouseOut);
         m_mcSoul.addEventListener("mouseOver",onMouseOver);
         m_btnAddSoul = this.m_content["fla_btnAddSoul"] as SimpleButton;
         m_btnAddSoul.addEventListener("click",onAddSoulClick);
         m_mcSoulWeapon = this.m_mcSoul["fla_mcInfo"]["fla_mcWeapon"];
         m_mcSoulWeapon.gotoAndStop(1);
         m_mcUpFlag = this.m_mcSoul["fla_mcInfo"]["fla_mcUpFlag"];
         m_tip = new F_itemTip(m_mcSoulWeapon);
         m_tip.tipWidth = 60;
         m_mcNation = this.m_mcSoul["fla_mcInfo"]["fla_mcNation"];
         m_mcNation.gotoAndStop(1);
         m_mcBattleFlag = this.m_mcSoul["fla_mcInfo"]["fla_mcBattleFlag"];
         m_mcBattleFlag.x = -30;
         m_mcBattleFlag.y = 200;
         m_mcBattleFlag.mouseChildren = false;
         m_mcBattleFlag.mouseEnabled = false;
         m_soulAvatar = new ResetBitmap();
         m_battleSoul = m_mcSoul["fla_mcPlaceHolder"] as MovieClip;
         m_battleSoul.addChild(m_soulAvatar);
         m_soulAvatar.addEventListener("IconComplete",avatarComplete);
         m_txtLvl = new F_label(m_mcSoul["fla_txtLvl"]);
         m_txtLvl.visible = false;
      }
      
      private function avatarComplete(param1:Event) : void
      {
         var _loc2_:int = 44;
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         if(m_soulData)
         {
            if(m_soulData.slotId == GameData.me.slotID)
            {
               this.m_mcOver.gotoAndStop(2);
            }
            else
            {
               this.m_mcOver.gotoAndStop(1);
            }
            this.m_mcOver.visible = true;
         }
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         this.m_mcOver.visible = false;
      }
      
      private function onSoulClick(param1:MouseEvent) : void
      {
         if(this.m_soulData)
         {
            SoulModel.getInstance().curShowSoul = m_soulData;
            SoulControl.getInstance().openPanel();
            Global.g_LocalEvents.dispatchEvent(new LocalEvent("SOUL_CUR_SLOT_CHANGE",this.m_slot));
         }
      }
      
      private function onAddSoulClick(param1:MouseEvent) : String
      {
         ThousandTowerControl.getInstance().openSoulClassPanel(m_slot);
         return undefined;
      }
      
      public function refresh() : void
      {
         var _loc1_:SoulSlotXmlData = null;
         var _loc2_:String = null;
         this.m_reload = false;
         m_soulData = SoulModel.getInstance().getSoul(this.m_slot);
         if(m_soulData)
         {
            this.m_mcSoul.visible = true;
            this.m_btnAddSoul.visible = false;
            _loc1_ = SoulModel.getInstance().getAttrKeyBox().getValue(m_soulData.ball.itemId);
            m_mcSoulWeapon.gotoAndStop(_loc1_.weaponType);
            m_tip.tipContent = constCFG.SoulWeaponClassName[_loc1_.weaponType];
            this.m_mcNation.gotoAndStop(_loc1_.country);
            m_mcBattleFlag.visible = m_soulData.slotId == GameData.me.slotID;
            m_avatarData = DataSoulAvatarControl.getInstance().getSoulAvata(m_soulData.ball.avatarResId);
            _loc2_ = m_avatarData.avatarName;
            if(m_soulData.ball.soulSkinItem > 0)
            {
               _loc2_ = _loc2_ + "_" + m_soulData.ball.soulSkinItem + "_long";
            }
            else
            {
               _loc2_ += "_long";
            }
            trace("_res = " + _loc2_);
            if(m_soulData.slotId == GameData.me.slotID)
            {
               m_soulAvatar.getBitmapDataByStr(_loc2_);
               this.m_mcSoulBg.gotoAndStop(2);
               m_soulAvatar.x = -108;
               m_soulAvatar.y = -289;
               m_mcSoulWeapon.x = -3;
               m_mcSoulWeapon.y = 8;
               this.m_mcUpFlag.y = -27;
               this.m_mcUpFlag.x = 74;
               this.m_mcNation.x = -3;
               this.m_mcNation.y = -24;
            }
            else
            {
               m_soulAvatar.getBitmapDataByStr(_loc2_,1,108,237);
               this.m_mcSoulBg.gotoAndStop(1);
               m_soulAvatar.x = -97;
               m_soulAvatar.y = -266;
               m_mcSoulWeapon.x = 8;
               m_mcSoulWeapon.y = 32;
               this.m_mcUpFlag.y = -5;
               this.m_mcUpFlag.x = 62;
               this.m_mcNation.x = 8;
               this.m_mcNation.y = 0;
            }
            this.m_mcUpFlag.visible = ThousandTowerControl.getInstance().checkIsUp(_loc1_);
         }
         else
         {
            this.m_mcSoul.visible = false;
            this.m_btnAddSoul.visible = true;
         }
         resetSoulPosition();
      }
      
      private function resetSoulPosition() : void
      {
         var _loc1_:int = int(GameData.me.slotID);
         if(this.m_slot <= _loc1_)
         {
            this.m_content.x = this.m_initPosX - 21;
            if(this.m_slot == _loc1_)
            {
               this.m_content.x += 10.5;
            }
         }
         else
         {
            this.m_content.x = this.m_initPosX;
         }
      }
   }
}

