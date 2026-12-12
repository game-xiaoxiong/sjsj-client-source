package ui.soul.deityWeapon
{
   import cfg.constCFG;
   import control.load.ResetBitmap;
   import data.GameData;
   import data.propData.PropBaseData;
   import data.propData.PropFitData;
   import data.soul.DeityWeaponXmlData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import data.soul.SoulSlotXmlData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import newFunc.deityWeapon.DeityWeaponControl;
   import newFunc.deityWeapon.DeityWeaponData;
   import newFunc.deityWeapon.DeityWeaponHoleGrid;
   import ui.properties.TypeSetting;
   import uiComponent.F_displayPlugin;
   import uiComponent.grid.F_absGrid;
   import uiComponent.group.F_numGroup;
   import uiComponent.movieClip.F_godWeaponFrame;
   import uiComponent.text.F_label;
   import utils.StringUtil;
   
   public class DeityWeaponPanel extends F_displayPlugin
   {
      
      private var m_content:MovieClip;
      
      private var m_btnGet:SimpleButton;
      
      private var m_txtName:F_label;
      
      private var m_txtDesc:F_label;
      
      private var m_combatEff:F_numGroup;
      
      private var m_mcWeaponShow:F_godWeaponFrame;
      
      private var m_btnPre:SimpleButton;
      
      private var m_btnNext:SimpleButton;
      
      private var m_txtPageNum:F_label;
      
      private var m_mcActiveSkill:MovieClip;
      
      private var m_mcPassiveSkill:MovieClip;
      
      private var m_activeSkillGrid:F_absGrid;
      
      private var m_passiveSkillGrid:F_absGrid;
      
      private var m_mcAttr:MovieClip;
      
      private var m_weaponVec:Vector.<DeityWeaponGrid>;
      
      private var m_txtAttrVec:Vector.<F_label>;
      
      private var m_curPage:int = 1;
      
      private var m_maxPage:int;
      
      private var m_pageSize:int = 3;
      
      private var kSoulData:SoulSlotData;
      
      private var deityWeaponList:Array;
      
      private var wearWeaponData:DeityWeaponData;
      
      private var weaponXmlData:DeityWeaponXmlData;
      
      private var soulXmlData:SoulSlotXmlData;
      
      private var m_iconHolder:MovieClip;
      
      private var m_qualityIcon:ResetBitmap;
      
      private var m_holeVec:Vector.<DeityWeaponHoleGrid>;
      
      public function DeityWeaponPanel(param1:MovieClip)
      {
         super(param1);
         m_content = param1;
         initUI();
      }
      
      protected function initUI() : void
      {
         var _loc5_:DeityWeaponGrid = null;
         var _loc1_:int = 0;
         var _loc2_:DeityWeaponHoleGrid = null;
         _loc1_ = 0;
         var _loc3_:F_label = null;
         _loc1_ = 0;
         m_txtName = new F_label(m_content["fla_txtWeaponName"]);
         m_txtDesc = new F_label(m_content["fla_txtWeaponDesc"]);
         m_btnGet = m_content["fla_btnGet"] as SimpleButton;
         m_combatEff = new F_numGroup(m_content["fla_mcCombatEff"]);
         m_mcWeaponShow = new F_godWeaponFrame(m_content["fla_mcAvatarHolder"]);
         var _loc4_:MovieClip = m_content["fla_mcPage"] as MovieClip;
         m_btnPre = _loc4_["fla_btnPrePage"] as SimpleButton;
         m_btnNext = _loc4_["fla_btnNextPage"] as SimpleButton;
         m_txtPageNum = new F_label(_loc4_["fla_textPage"] as TextField);
         m_weaponVec = new Vector.<DeityWeaponGrid>();
         _loc1_ = 1;
         while(_loc1_ < 4)
         {
            _loc5_ = new DeityWeaponGrid(m_content["fla_mcWeaponItem" + _loc1_]);
            m_weaponVec.push(_loc5_);
            _loc1_++;
         }
         m_holeVec = new Vector.<DeityWeaponHoleGrid>();
         _loc1_ = 1;
         while(_loc1_ < 4)
         {
            _loc2_ = new DeityWeaponHoleGrid(_loc1_,m_content["fla_mcHole" + _loc1_]);
            m_holeVec.push(_loc2_);
            _loc1_++;
         }
         m_btnGet.addEventListener("click",onGetClick);
         m_btnPre.addEventListener("click",onPrePage);
         m_btnNext.addEventListener("click",onNextPage);
         m_mcActiveSkill = m_content["fla_mcActiveSkill"];
         m_mcPassiveSkill = m_content["fla_mcPassiveSkill"];
         m_activeSkillGrid = new F_absGrid(1,m_mcActiveSkill["fla_mcItem"]);
         m_passiveSkillGrid = new F_absGrid(1,m_mcPassiveSkill["fla_mcItem"]);
         m_mcAttr = m_content["fla_mcAttr"];
         m_txtAttrVec = new Vector.<F_label>();
         _loc1_ = 1;
         while(_loc1_ < 8)
         {
            _loc3_ = new F_label(m_mcAttr["fla_txtAttr" + _loc1_]);
            m_txtAttrVec.push(_loc3_);
            _loc1_++;
         }
         m_iconHolder = m_content["fla_mcIconHolder"];
         m_qualityIcon = new ResetBitmap();
         m_iconHolder.addChild(m_qualityIcon);
      }
      
      private function onGetClick(param1:MouseEvent) : void
      {
         trace("do get do get");
         DeityWeaponControl.getInstance().openMakePanel(this.kSoulData.itemId);
      }
      
      private function onPrePage(param1:MouseEvent) : void
      {
         if(m_curPage > 1)
         {
            m_curPage = m_curPage - 1;
            refreshPage();
         }
      }
      
      private function onNextPage(param1:MouseEvent) : void
      {
         if(m_curPage < m_maxPage)
         {
            m_curPage = m_curPage + 1;
            refreshPage();
         }
      }
      
      private function refreshPage() : void
      {
         var _loc1_:DeityWeaponGrid = null;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         _loc2_ = 1;
         while(_loc2_ <= this.m_pageSize)
         {
            _loc3_ = (this.m_curPage - 1) * this.m_pageSize + _loc2_ - 1;
            _loc1_ = m_weaponVec[_loc2_ - 1];
            _loc1_.setData(this.deityWeaponList[_loc3_]);
            _loc2_++;
         }
         m_txtPageNum.text = this.m_curPage + "/" + this.m_maxPage;
      }
      
      public function refresh(param1:Boolean = false) : void
      {
         this.kSoulData = SoulModel.getInstance().curShowSoul;
         soulXmlData = GameData.g_soulKeyBox.getValue(this.kSoulData.itemId);
         refreshWeaponList();
         wearWeaponData = DeityWeaponControl.getInstance().getWearDeityWeapon(this.kSoulData);
         this.refreshWeaponData();
      }
      
      public function refreshWeaponList(param1:Boolean = true) : void
      {
         deityWeaponList = DeityWeaponControl.getInstance().getDeityWeaponList(this.kSoulData);
         if(deityWeaponList.length % this.m_pageSize == 0)
         {
            this.m_maxPage = deityWeaponList.length / this.m_pageSize;
         }
         else
         {
            this.m_maxPage = int(deityWeaponList.length / this.m_pageSize) + 1;
         }
         if(param1)
         {
            this.m_curPage = 1;
         }
         if(this.m_curPage > this.m_maxPage)
         {
            this.m_curPage = this.m_maxPage;
         }
         this.refreshPage();
      }
      
      public function refreshWeaponData() : void
      {
         var _loc1_:PropBaseData = null;
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         _loc1_ = null;
         _loc2_ = 0;
         if(this.wearWeaponData)
         {
            weaponXmlData = SoulModel.getInstance().getDeityWeapon().getValue(this.wearWeaponData.itemId);
            if(weaponXmlData)
            {
               _loc1_ = GameData.g_propList.getProp(this.wearWeaponData.itemId);
               this.m_txtName.htmlText = TypeSetting.nameQuality(_loc1_.name,this.wearWeaponData.quality);
               this.m_txtDesc.text = weaponXmlData.desc;
               m_mcWeaponShow.setAvatar(this.weaponXmlData.avatarRes);
               m_mcWeaponShow.soulId = kSoulData.itemId;
               this.m_mcPassiveSkill.visible = this.wearWeaponData.quality == 4;
               if(this.wearWeaponData.quality == 4)
               {
                  this.m_passiveSkillGrid.addOrUpdateIcon(GameData.g_skillAll.getSkill(weaponXmlData.passiveSkill[0]));
               }
               _loc3_ = 0;
               _loc2_ = int(kSoulData.ball.soulBallSkillArr[1]);
               _loc3_ = _loc2_ % 10;
               this.m_activeSkillGrid.addOrUpdateIcon(GameData.g_skillAll.getSkill(weaponXmlData.talentSkill[0] - 1 + _loc3_));
            }
            else
            {
               _loc1_ = GameData.g_propList.getProp(soulXmlData.deityWeaponId);
               this.m_txtName.htmlText = TypeSetting.nameQuality(_loc1_.name,this.wearWeaponData.quality);
               this.m_txtDesc.text = _loc1_.remark;
               if((soulXmlData.awakeType == 2 || soulXmlData.awakeMode == 2) && kSoulData.ball.awakeLevel >= 0)
               {
                  m_mcWeaponShow.resetSoul(kSoulData.itemId * 100 + 10,kSoulData.ball.activeDoubleShape == 1);
               }
               else
               {
                  m_mcWeaponShow.resetSoul(kSoulData.itemId,kSoulData.ball.activeDoubleShape == 1);
               }
               this.m_mcPassiveSkill.visible = false;
               _loc2_ = int(kSoulData.ball.soulBallSkillArr[1]);
               this.m_activeSkillGrid.addOrUpdateIcon(GameData.g_skillAll.getSkill(_loc2_));
            }
            m_qualityIcon.getBitmapDataByStr(constCFG.Soul_Quality_Icon1[this.wearWeaponData.quality]);
            this.refreshAttr();
            this.showHole();
         }
      }
      
      private function showHole() : void
      {
         var _loc2_:DeityWeaponHoleGrid = null;
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < m_holeVec.length)
         {
            _loc2_ = m_holeVec[_loc1_];
            _loc2_.setShow(this.wearWeaponData.quality >= 3);
            if(this.wearWeaponData.quality >= 3)
            {
               _loc2_.setData(this.wearWeaponData);
            }
            _loc1_++;
         }
      }
      
      public function refreshAttr() : void
      {
         var _loc10_:int = 0;
         var _loc12_:int = 0;
         var _loc11_:int = 0;
         var _loc13_:int = 0;
         var _loc5_:int = 0;
         var _loc1_:PropFitData = null;
         var _loc7_:Array = null;
         var _loc3_:String = null;
         var _loc6_:int = 0;
         var _loc2_:Array = null;
         _loc5_ = 0;
         var _loc4_:Array = [0,0,0,0,0,0,0];
         if(soulXmlData)
         {
            _loc10_ = soulXmlData.deityWeaponStartParam[0] + (this.kSoulData.ball.soulBallLv - 1) * (soulXmlData.deityWeaponInt[0] * this.wearWeaponData.getGrowUp());
            _loc12_ = soulXmlData.deityWeaponStartParam[1] + (this.kSoulData.ball.soulBallLv - 1) * (soulXmlData.deityWeaponInt[1] * this.wearWeaponData.getGrowUp());
            _loc11_ = soulXmlData.deityWeaponStartParam[2] + (this.kSoulData.ball.soulBallLv - 1) * (soulXmlData.deityWeaponInt[2] * this.wearWeaponData.getGrowUp());
         }
         var _loc8_:int = (_loc10_ * 40 + (_loc12_ + _loc11_) * 6) / 15;
         if(this.wearWeaponData.orbmentList && this.kSoulData.ball.soulBallLv == 100)
         {
            _loc13_ = 0;
            _loc5_ = 0;
            while(_loc5_ < this.wearWeaponData.orbmentList.length)
            {
               _loc13_ = int(this.wearWeaponData.orbmentList[_loc5_]);
               if(_loc13_ > 0)
               {
                  _loc1_ = GameData.g_propList.getProp(_loc13_) as PropFitData;
                  if(_loc1_)
                  {
                     _loc7_ = _loc1_.descString;
                     _loc3_ = "";
                     _loc6_ = 0;
                     while(_loc6_ < _loc7_.length)
                     {
                        _loc2_ = StringUtil.extractStringToArray(_loc7_[_loc6_]);
                        if(_loc2_[0] == "ADD")
                        {
                           switch(_loc2_[1])
                           {
                              case "MAX_HP":
                                 var _loc14_:* = 0;
                                 var _loc15_:* = _loc4_[_loc14_] + int(_loc2_[2]);
                                 _loc4_[_loc14_] = _loc15_;
                                 break;
                              case "ATK":
                                 _loc15_ = 1;
                                 _loc14_ = _loc4_[_loc15_] + int(_loc2_[2]);
                                 _loc4_[_loc15_] = _loc14_;
                                 break;
                              case "DEF":
                                 _loc14_ = 4;
                                 _loc15_ = _loc4_[_loc14_] + int(_loc2_[2]);
                                 _loc4_[_loc14_] = _loc15_;
                                 break;
                              case "HIT":
                                 _loc15_ = 2;
                                 _loc14_ = _loc4_[_loc15_] + int(_loc2_[2]);
                                 _loc4_[_loc15_] = _loc14_;
                                 break;
                              case "PARRY":
                                 _loc14_ = 6;
                                 _loc15_ = _loc4_[_loc14_] + int(_loc2_[2]);
                                 _loc4_[_loc14_] = _loc15_;
                                 break;
                              case "CRITICAL":
                                 _loc15_ = 3;
                                 _loc14_ = _loc4_[_loc15_] + int(_loc2_[2]);
                                 _loc4_[_loc15_] = _loc14_;
                                 break;
                              case "TEN":
                                 _loc14_ = 5;
                                 _loc15_ = _loc4_[_loc14_] + int(_loc2_[2]);
                                 _loc4_[_loc14_] = _loc15_;
                           }
                        }
                        _loc6_++;
                     }
                  }
               }
               _loc5_++;
            }
         }
         var _loc9_:int = (_loc4_[0] + _loc4_[1] * 40 + _loc4_[4] * 8 + (_loc4_[2] + _loc4_[6] + _loc4_[3] + _loc4_[5]) * 6) / 15;
         m_combatEff.NumValue = _loc8_ + _loc9_;
         _loc4_[1] += _loc10_;
         _loc4_[2] += _loc12_;
         _loc4_[3] += _loc11_;
         _loc5_ = 0;
         while(_loc5_ < _loc4_.length)
         {
            (this.m_txtAttrVec[_loc5_] as F_label).text = _loc4_[_loc5_].toString();
            _loc5_++;
         }
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
   }
}

