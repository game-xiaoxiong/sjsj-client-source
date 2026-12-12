package func.handBook.ui.soulInfo
{
   import data.GameData;
   import data.propData.PropBaseData;
   import data.soul.SoulLevelXmlData;
   import data.soul.SoulModel;
   import data.soulAttrCalculater.SoulAttrCalculater;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import func.handBook.ui.soulCollect.HandBookCollectData;
   import ui.soul.soulInfo.AttrGraphics;
   import uiComponent.ProgressBar.F_progressBar;
   import uiComponent.text.F_label;
   
   public class HandBookSoulInfoAttr
   {
      
      private var m_content:MovieClip;
      
      private var m_mcExpBar:F_progressBar;
      
      private var m_textExp:F_label;
      
      private var m_mcAttrHolder:MovieClip;
      
      private var m_attrGraphics:AttrGraphics;
      
      private var m_txtWeaponKind:F_label;
      
      private var m_txtCombat:F_label;
      
      private var m_txtLevel:F_label;
      
      public function HandBookSoulInfoAttr(param1:MovieClip)
      {
         super();
         m_content = param1;
         initName();
      }
      
      private function initName() : void
      {
         m_mcExpBar = new F_progressBar(m_content["fla_mcExpBar"] as MovieClip);
         m_textExp = new F_label(m_content["fla_textExp"] as TextField);
         m_mcAttrHolder = m_content["fla_mcAttrHolder"] as MovieClip;
         m_attrGraphics = new AttrGraphics();
         m_mcAttrHolder.addChild(m_attrGraphics);
         m_txtCombat = new F_label(m_content["fla_txtCombat"] as TextField);
         m_txtWeaponKind = new F_label(m_content["fla_txtWeaponKind"] as TextField);
         m_txtLevel = new F_label(m_content["fla_txtLevel"] as TextField);
      }
      
      public function refresh(param1:HandBookCollectData) : void
      {
         var _loc2_:SoulLevelXmlData = null;
         var _loc5_:PropBaseData = GameData.g_goodsList.getItem(param1.specId);
         if(_loc5_)
         {
            SoulAttrCalculater.getInstance().calcAttr(_loc5_);
            m_txtCombat.text = SoulAttrCalculater.getInstance().combat.toString();
         }
         else
         {
            _loc5_ = param1.ball;
            SoulAttrCalculater.getInstance().calcAttr(_loc5_);
            m_txtCombat.text = "？？？";
         }
         m_attrGraphics.updateAttr(SoulAttrCalculater.getInstance().finalAttrArr,SoulAttrCalculater.getInstance().equipAttrArr,SoulAttrCalculater.getInstance().maxAttrArr,param1.ball.soulBallLv);
         var _loc4_:int = int(_loc5_.soulBallLv);
         if(_loc4_ == 100)
         {
            _loc2_ = SoulModel.getInstance().getLevelKeyBox().getValue(100);
         }
         else
         {
            _loc2_ = SoulModel.getInstance().getLevelKeyBox().getValue(_loc5_.soulBallLv + 1);
         }
         var _loc3_:int = int(SoulModel.getInstance().travelerExp(_loc5_,_loc2_.exp));
         if(_loc5_.soulRebirth > 0)
         {
            _loc3_ = int(SoulModel.getInstance().travelerExp(_loc5_,_loc2_.rebirthExp));
         }
         m_textExp.text = _loc5_.soulBallExp + "/" + _loc3_;
         m_mcExpBar.maxValue = _loc3_;
         m_mcExpBar.nowValue = _loc5_.soulBallExp;
         m_txtLevel.text = _loc5_.soulBallLv.toString();
         if(param1.ownSoul)
         {
            m_txtWeaponKind.text = _loc5_.soulBallWeapon;
         }
         else
         {
            m_txtWeaponKind.text = "？？？";
         }
      }
   }
}

