package func.handBook.ui.soulHall
{
   import cfg.Global;
   import cfg.constCFG;
   import control.data.DataSoulAvatarControl;
   import control.load.ResetBitmap;
   import data.GameData;
   import data.SoulAvatarData;
   import data.propData.PropBaseData;
   import data.soulAttrCalculater.SoulAttrCalculater;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.handBook.HandBookModule;
   import ui.newGuide.panel.Monster4StoryAnimation;
   import ui.soul.soulForce.ElementIcon;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   
   public class HandBookSoulItem
   {
      
      private static const MENTALMETHOD_NAME:Array = ["绝学","神功","身法","秘籍","心经","宝典","真言","灵决"];
      
      private var m_content:MovieClip;
      
      private var m_slot:int;
      
      private var m_data:PropBaseData;
      
      private var m_btnShow:SimpleButton;
      
      private var m_textBattle:F_label;
      
      private var m_mcBattleName:MovieClip;
      
      private var m_textSoulName:F_label;
      
      private var m_textSoulLevel:F_label;
      
      private var m_mcSoulName:MovieClip;
      
      private var m_mcAvatarHolder:MovieClip;
      
      private var m_mcElementIconHolder:MovieClip;
      
      private var m_mcElementIconHolder1:MovieClip;
      
      private var m_mcQualityIconHolder:MovieClip;
      
      private var m_ElementIcon:ElementIcon;
      
      private var m_ElementIcon1:ElementIcon;
      
      private var m_QualityIcon:ResetBitmap;
      
      private var m_avatar:ResetBitmap;
      
      private var m_monsterAnimation:Monster4StoryAnimation;
      
      private var m_textBeastName:F_label;
      
      private var m_mcMentalMethod1:MovieClip;
      
      private var m_mcMentalMethod2:MovieClip;
      
      private var m_mcMentalMethod3:MovieClip;
      
      private var m_tip1:F_itemTip;
      
      private var m_tip2:F_itemTip;
      
      private var m_tip3:F_itemTip;
      
      private var m_soulForce1:int = 0;
      
      private var m_soulForce2:int = 0;
      
      public function HandBookSoulItem(param1:int)
      {
         super();
         m_slot = param1;
         m_content = Global.g_ResourcesManager.getResForDisObj("Fla_OneSoul_Mc") as MovieClip;
         initName();
      }
      
      private function initName() : void
      {
         m_btnShow = m_content["fla_btnShow"] as SimpleButton;
         m_btnShow.addEventListener("click",onShow);
         m_mcBattleName = m_content["fla_mcBattleName"] as MovieClip;
         m_textBattle = new F_label(m_mcBattleName["fla_textBattlePoint"] as TextField);
         m_textSoulLevel = new F_label(m_mcBattleName["fla_textSoulLevel"] as TextField);
         m_mcSoulName = m_content["fla_mcSoulName"] as MovieClip;
         m_textSoulName = new F_label(m_mcSoulName["fla_textSoulName"] as TextField);
         m_mcAvatarHolder = m_content["fla_mcAvatarHolder"] as MovieClip;
         m_avatar = new ResetBitmap();
         m_mcAvatarHolder.addChild(m_avatar);
         m_mcElementIconHolder = m_content["fla_mcElementIconHolder"] as MovieClip;
         m_ElementIcon = new ElementIcon();
         m_mcElementIconHolder.addChild(m_ElementIcon);
         m_mcElementIconHolder1 = m_content["fla_mcElementIconHolder1"] as MovieClip;
         m_ElementIcon1 = new ElementIcon();
         m_mcElementIconHolder1.addChild(m_ElementIcon1);
         m_mcQualityIconHolder = m_content["fla_mcQualityIconHolder"] as MovieClip;
         m_QualityIcon = new ResetBitmap();
         m_mcQualityIconHolder.addChild(m_QualityIcon);
         var _loc1_:MovieClip = m_content["fla_mcBeast"];
         m_monsterAnimation = new Monster4StoryAnimation();
         _loc1_.addChild(m_monsterAnimation);
         m_textBeastName = new F_label(m_mcBattleName["fla_textBeast"] as TextField);
         m_mcMentalMethod1 = m_content["fla_mcMentalMethod1"];
         m_mcMentalMethod1.visible = false;
         m_mcMentalMethod2 = m_content["fla_mcMentalMethod2"];
         m_mcMentalMethod2.visible = false;
         m_mcMentalMethod3 = m_content["fla_mcMentalMethod3"];
         m_mcMentalMethod3.visible = false;
         m_tip1 = new F_itemTip(m_mcMentalMethod1);
         m_tip1.tipWidth = 160;
         m_tip2 = new F_itemTip(m_mcMentalMethod2);
         m_tip2.tipWidth = 160;
         m_tip3 = new F_itemTip(m_mcMentalMethod3);
         m_tip3.tipWidth = 160;
      }
      
      private function onShow(param1:MouseEvent) : void
      {
         HandBookHallControl.getInstance().chooseShowSlot(m_slot);
         HandBookModule.getInstance().openSoulHallSetPanel();
      }
      
      public function get content() : MovieClip
      {
         return this.m_content;
      }
      
      public function set displayBtnVisible(param1:Boolean) : void
      {
         m_btnShow.visible = param1;
      }
      
      public function resetPosition(param1:int, param2:int) : void
      {
         this.m_content.x = param1;
         this.m_content.y = param2;
      }
      
      public function set soulData(param1:PropBaseData) : void
      {
         var _loc3_:int = 0;
         var _loc9_:SoulAvatarData = null;
         var _loc10_:String = null;
         var _loc5_:SoulAvatarData = null;
         var _loc6_:int = 0;
         var _loc14_:Array = null;
         var _loc7_:Array = null;
         var _loc4_:Array = null;
         var _loc11_:String = null;
         var _loc8_:* = null;
         var _loc2_:int = 0;
         var _loc12_:int = 0;
         var _loc13_:String = null;
         _loc6_ = 0;
         m_data = param1;
         m_mcMentalMethod1.visible = false;
         m_mcMentalMethod2.visible = false;
         m_mcMentalMethod3.visible = false;
         if(param1)
         {
            m_mcSoulName.visible = true;
            if(param1.combat > 0)
            {
               m_textBattle.text = param1.combat.toString();
            }
            else
            {
               SoulAttrCalculater.getInstance().calcAttr(param1);
               m_textBattle.text = SoulAttrCalculater.getInstance().combat.toString();
            }
            m_textSoulName.text = param1.name;
            m_textSoulLevel.visible = true;
            m_textSoulLevel.text = "Lv" + param1.soulBallLv;
            m_QualityIcon.getBitmapDataByStr(constCFG.getQualityIcon(param1));
            m_ElementIcon.update(param1,1);
            m_ElementIcon1.update(param1,2);
            m_ElementIcon1.visible = param1.extendAbilitySecond != 0;
            _loc3_ = int(param1.avatarResId);
            _loc9_ = DataSoulAvatarControl.getInstance().getSoulAvata(_loc3_);
            _loc10_ = _loc9_.bodyName;
            if(param1.soulSkinItem > 0)
            {
               _loc5_ = DataSoulAvatarControl.getInstance().getSoulAvata(param1.itemId);
               _loc10_ = _loc5_.bodyName + "_" + param1.soulSkinItem;
               if(_loc5_.skinPosition)
               {
                  _loc6_ = 0;
                  while(_loc6_ < _loc5_.skinPosition.length)
                  {
                     _loc14_ = _loc5_.skinPosition[_loc6_];
                     if(param1.soulSkinItem == _loc14_[0])
                     {
                        m_avatar.x = _loc14_[1];
                        m_avatar.y = _loc14_[2];
                        break;
                     }
                     _loc6_++;
                  }
               }
            }
            else
            {
               m_avatar.x = _loc9_.bodyX;
               m_avatar.y = _loc9_.bodyY;
            }
            m_avatar.getBitmapDataByStr(_loc10_);
            if(m_data.beastSlot)
            {
               _loc7_ = m_data.getBeastInfo(m_data.beastSlot);
               this.m_monsterAnimation.resetMonsterData(_loc7_[0]);
               m_textBeastName.text = GameData.g_propList.getProp(_loc7_[0]).name + "资质：" + _loc7_[1];
               this.m_monsterAnimation.visible = true;
            }
            else
            {
               this.m_monsterAnimation.visible = false;
               m_textBeastName.text = "";
            }
            _loc4_ = param1.mentalMethodList;
            _loc11_ = "";
            _loc2_ = 0;
            _loc12_ = 0;
            _loc13_ = "心法:";
            _loc6_ = 0;
            while(_loc6_ < _loc4_.length)
            {
               if(_loc6_ % 2 == 0)
               {
                  _loc13_ += "\n";
               }
               _loc11_ = _loc4_[_loc6_];
               _loc2_ = int(param1.mentalMethodQualityList[_loc6_]);
               if(_loc2_ > _loc12_)
               {
                  _loc12_ = _loc2_;
               }
               switch(_loc2_ - 4)
               {
                  case 0:
                     _loc13_ += "<font color=\'#9900FF\'>" + MENTALMETHOD_NAME[_loc6_] + " Lv" + param1.mentalMethodLvlList[_loc6_] + "   </font>";
                     break;
                  case 1:
                     _loc13_ += "<font color=\'#FFCC00\'>" + MENTALMETHOD_NAME[_loc6_] + " Lv" + param1.mentalMethodLvlList[_loc6_] + "   </font>";
                     break;
                  default:
                     _loc13_ += MENTALMETHOD_NAME[_loc6_] + " Lv" + param1.mentalMethodLvlList[_loc6_] + "   ";
               }
               _loc6_++;
            }
            switch(_loc12_)
            {
               case 0:
                  break;
               case 4:
                  this.m_mcMentalMethod2.visible = true;
                  this.m_tip2.tipContent = _loc13_;
                  break;
               case 5:
                  this.m_mcMentalMethod3.visible = true;
                  this.m_tip3.tipContent = _loc13_;
                  break;
               default:
                  this.m_mcMentalMethod1.visible = true;
                  this.m_tip1.tipContent = _loc13_;
            }
         }
         else
         {
            m_mcSoulName.visible = false;
            m_textSoulLevel.visible = false;
            m_QualityIcon.bitmapData = null;
            m_ElementIcon.update(null);
            m_ElementIcon1.update(null);
            m_avatar.bitmapData = null;
            m_textBattle.text = "0";
            m_monsterAnimation.visible = false;
         }
      }
   }
}

