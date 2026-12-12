package func.soulSkin
{
   import control.mall.MallData;
   import control.mall.MallDataControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import data.propData.PropFitData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import data.soulAttrCalculater.SoulAttrCalculater;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import net.protocol.soul.Send;
   import newFunc.mentalMethod.MentalMethodControl;
   import ui.prompt.PromptControl;
   import ui.shop.ShopControl;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   import utils.ColorTool;
   import utils.DateManage;
   import utils.StringUtil;
   
   public class SoulSkinListItem
   {
      
      private static const SKILL_NONE:int = 0;
      
      private static const SKILL_LEARN:int = 1;
      
      private static const SKILL_UPGRADE:int = 2;
      
      private static const SKILL_FULL:int = 3;
      
      private var m_content:MovieClip;
      
      private var m_skillId:int;
      
      private var m_status:int;
      
      private var m_equiped:Boolean;
      
      private var m_txtName:F_label;
      
      private var m_txtTime:F_label;
      
      private var m_icon:F_absGrid;
      
      private var m_mcPointTips:Vector.<F_itemTip>;
      
      private var m_mcUsing:MovieClip;
      
      private var m_mcOwn:MovieClip;
      
      private var m_mcNoOwn:MovieClip;
      
      private var m_mcMask:MovieClip;
      
      private var m_mcSelect:MovieClip;
      
      private var m_btnPreview:SimpleButton;
      
      private var m_btnBuy:SimpleButton;
      
      private var m_btnOut:SimpleButton;
      
      private var m_btnWear:SimpleButton;
      
      private var m_index:int;
      
      private var m_isWear:Boolean;
      
      private var _skinData:Object;
      
      private var m_mcSkinTage:MovieClip;
      
      private var m_pageIndex:int;
      
      private var m_mcPrice:MovieClip;
      
      private var m_txtPrice:F_label;
      
      private var _soulData:SoulSlotData;
      
      private var m_active:Boolean;
      
      public function SoulSkinListItem(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_index = param2;
         initPanel();
      }
      
      private function initPanel() : void
      {
         m_txtName = new F_label(m_content["fla_textSkillName"] as TextField);
         m_txtTime = new F_label(m_content["fla_mcTime"] as TextField);
         m_icon = new F_absGrid(1,m_content["fla_mcOrbmentSkill"] as MovieClip);
         m_mcUsing = m_content["fla_mcUsing"] as MovieClip;
         m_mcOwn = m_content["fla_mcOwn"] as MovieClip;
         m_mcNoOwn = m_content["fla_mcNoOwn"] as MovieClip;
         m_mcSelect = m_content["fla_mcSelect"] as MovieClip;
         m_btnPreview = m_content["fla_btnPreview"] as SimpleButton;
         m_btnBuy = m_content["fla_btnBuy"] as SimpleButton;
         m_btnOut = m_content["fla_btnOut"] as SimpleButton;
         m_btnWear = m_content["fla_btnWear"] as SimpleButton;
         m_mcSkinTage = m_content["fla_mcSkinTage"] as MovieClip;
         m_mcPrice = m_content["fla_mcPrice"] as MovieClip;
         m_txtPrice = new F_label(m_content["fla_mcPrice"]["fla_txtPrice"] as TextField);
      }
      
      public function resetData(param1:int, param2:Object = null) : void
      {
         var _loc12_:PropBaseData = null;
         var _loc5_:int = 0;
         var _loc14_:int = 0;
         var _loc8_:Boolean = false;
         var _loc6_:MallData = null;
         var _loc3_:int = 0;
         var _loc13_:int = 0;
         _loc5_ = 0;
         _loc14_ = 0;
         _loc8_ = false;
         _loc6_ = null;
         _loc5_ = 0;
         var _loc10_:Array = null;
         var _loc7_:String = null;
         _loc8_ = false;
         _loc6_ = null;
         _loc10_ = null;
         _loc7_ = null;
         var _loc9_:int = 0;
         var _loc4_:Array = null;
         var _loc16_:int = 0;
         var _loc15_:int = 0;
         var _loc17_:int = 0;
         var _loc11_:Boolean = false;
         _loc6_ = null;
         this._skinData = param2;
         if(!param2)
         {
            resetView();
            return;
         }
         m_content.visible = true;
         m_mcSkinTage.visible = false;
         m_btnWear.visible = false;
         m_btnOut.visible = false;
         m_isWear = false;
         m_txtTime.text = "";
         m_txtTime.visible = false;
         m_mcPrice.visible = false;
         m_mcNoOwn.visible = false;
         m_mcOwn.visible = false;
         m_btnBuy.visible = false;
         m_mcUsing.visible = false;
         m_pageIndex = param1;
         m_btnWear.filters = null;
         switch(m_pageIndex - 1)
         {
            case 1:
            case 2:
               if(!param2[0])
               {
                  resetView();
                  return;
               }
               _loc5_ = int(param2[0]["ItemId"]);
               _loc12_ = GameData.g_propList.getProp(_loc5_);
               _loc12_.curHeapNum = param2[2];
               m_icon.addOrUpdateIcon(_loc12_);
               _loc10_ = PropFitData(_loc12_).descString;
               _loc7_ = "";
               m_txtName.text = _loc12_.name + "\n" + _loc7_;
               if(param2[3])
               {
                  m_txtTime.visible = true;
                  m_txtTime.text = "剩余时间：" + param2[3] + "天";
               }
               m_isWear = SoulSkinModule.getInstance().checkHasDiyItem(_loc5_);
               if(SoulSkinControl.getInstance().checkGroupSoulSkin())
               {
                  _loc6_ = MallDataControl.getInstance().getMallDataById(_loc5_);
                  if(_loc6_)
                  {
                     m_mcPrice.y = 40;
                     m_txtPrice.text = _loc6_.price;
                     m_mcPrice.visible = true;
                  }
                  m_mcSelect.visible = this.m_index == SoulSkinControl.getInstance().getGroupSelectIndex();
                  _loc8_ = true;
               }
               else
               {
                  _loc8_ = false;
                  m_mcSelect.visible = param2[4];
               }
               trace(param2[4]);
               m_mcUsing.visible = param2[4];
               m_mcOwn.visible = !param2[4] && m_isWear;
               setBtnBuyFilter(false);
               this.m_btnBuy.visible = _loc8_;
               this.m_btnWear.visible = !_loc8_ && !param2[4];
               this.m_btnOut.visible = !_loc8_ && param2[4];
               break;
            case 3:
               _loc5_ = int(param2["ItemId"]);
               _loc14_ = int(param2["Id"]);
               _loc12_ = GameData.g_propList.getProp(_loc5_);
               if(param2.num)
               {
                  _loc12_.curHeapNum = param2.num;
               }
               m_icon.addOrUpdateIcon(_loc12_);
               m_txtTime.text = "";
               m_btnPreview.visible = true;
               m_txtName.text = _loc12_.name;
               _soulData = SoulModel.getInstance().getSoul(SoulSkinControl.getInstance().soulID);
               if(SoulSkinControl.getInstance().checkGroupSoulSkin())
               {
                  _loc6_ = MallDataControl.getInstance().getMallDataById(_loc5_);
                  if(_loc6_)
                  {
                     m_mcPrice.y = 40;
                     m_txtPrice.text = _loc6_.price;
                     m_mcPrice.visible = true;
                  }
                  _loc8_ = true;
               }
               else
               {
                  _loc8_ = false;
                  this.m_btnWear.visible = param2.specId;
                  this.m_btnOut.visible = !param2.specId;
                  this.m_mcUsing.visible = _soulData.ball.waterId == _loc14_ && !param2.specId;
                  switch(int(_loc12_.quality) - 1)
                  {
                     case 0:
                        this.m_txtTime.text = "移速: 主城+22% 副本+6%";
                        break;
                     case 3:
                        this.m_txtTime.text = "移速: 主城+30% 副本+8%";
                  }
                  _loc3_ = 0;
                  if(!param2.specId)
                  {
                     _loc3_ = int(_soulData.ball.waterTime);
                  }
                  else
                  {
                     _loc3_ = SoulSkinModule.getInstance().checkWaterTime(param2.specId);
                  }
                  if(_loc3_ > 0)
                  {
                     m_txtTime.visible = true;
                     m_txtTime.text = "剩余时间：" + _loc3_ + "天";
                  }
               }
               setBtnBuyFilter(false);
               this.m_btnBuy.visible = _loc8_;
               break;
            case 4:
               _loc13_ = int(param2["MentalMethodLvl"]);
               _loc5_ = int(param2["ItemId"]);
               _loc14_ = int(param2["Id"]);
               _loc12_ = GameData.g_propList.getProp(_loc5_);
               m_icon.addOrUpdateIcon(_loc12_);
               m_txtTime.text = param2["Desc"];
               m_btnPreview.visible = true;
               m_txtName.text = _loc12_.name;
               _soulData = SoulModel.getInstance().getSoul(SoulSkinControl.getInstance().soulID);
               if(SoulSkinControl.getInstance().checkGroupSoulSkin())
               {
                  _loc6_ = MallDataControl.getInstance().getMallDataById(_loc5_);
                  if(_loc6_)
                  {
                     m_mcPrice.y = 40;
                     m_txtPrice.text = _loc6_.price;
                     m_mcPrice.visible = true;
                  }
                  _loc8_ = true;
               }
               else
               {
                  _loc8_ = false;
                  if(_loc13_ > 0)
                  {
                     m_active = MentalMethodControl.getInstance().checkActiveSuitHalo(_soulData,_loc13_);
                  }
                  else
                  {
                     m_active = SoulSkinModule.getInstance().checkHasHalo(_loc5_);
                  }
                  m_mcNoOwn.visible = !m_active && _soulData.ball.haloId != _loc14_;
                  this.m_btnWear.filters = ColorTool.FILTER_GREY_COLOR;
                  if(m_active)
                  {
                     this.m_btnWear.filters = null;
                  }
                  this.m_btnWear.visible = _soulData.ball.haloId != _loc14_;
                  this.m_btnOut.visible = _soulData.ball.haloId == _loc14_;
                  this.m_mcOwn.visible = m_active || _soulData.ball.haloId == _loc14_;
                  this.m_mcUsing.visible = _soulData.ball.haloId == _loc14_;
                  m_txtTime.visible = true;
               }
               setBtnBuyFilter(false);
               this.m_btnBuy.visible = _loc8_;
               break;
            case 5:
            case 6:
               break;
            default:
               _loc12_ = GameData.g_propList.getProp(param2.propId);
               m_icon.addOrUpdateIcon(_loc12_);
               _loc10_ = PropFitData(_loc12_).descString;
               _loc7_ = "";
               if(!this._skinData.isDefault)
               {
                  _loc9_ = 0;
                  while(_loc9_ < _loc10_.length)
                  {
                     _loc4_ = StringUtil.extractStringToArray(_loc10_[_loc9_]);
                     _loc16_ = int(SoulAttrCalculater.getAttrIdx(_loc4_[1]));
                     if(_loc4_[0] == "ADD")
                     {
                        _loc7_ += SoulAttrCalculater.ATTR_NAME[_loc16_] + ":+" + _loc4_[2] + "  ";
                     }
                     else if(_loc4_[0] == "MUL")
                     {
                     }
                     _loc9_++;
                  }
               }
               m_txtName.text = _loc12_.name + "\n" + _loc7_;
               if(_loc7_ != "")
               {
                  m_txtTime.y = 47;
                  m_mcPrice.y = 47;
               }
               else
               {
                  m_txtTime.y = 40;
                  m_mcPrice.y = 40;
               }
               m_txtTime.text = "";
               m_txtTime.visible = true;
               if(this._skinData.time > 0)
               {
                  _loc15_ = this._skinData.time - int(DateManage.getInstance().getTime().time / 1000);
                  _loc17_ = Math.ceil(_loc15_ / 3600 / 24);
                  m_txtTime.text = "剩余时间：" + _loc17_ + "天";
               }
               _loc11_ = SoulSkinModule.getInstance().checkHasSkinItem(this._skinData.propId);
               if(SoulSkinControl.getInstance().checkGroupSoulSkin())
               {
                  _loc6_ = MallDataControl.getInstance().getMallDataById(_skinData.propId);
                  if(_loc6_)
                  {
                     m_txtPrice.text = _loc6_.price;
                     m_mcPrice.visible = true;
                  }
                  m_mcSelect.visible = this.m_index == SoulSkinControl.getInstance().getGroupSelectIndex();
                  m_isWear = SoulSkinModule.getInstance().checkSkinWear(this._skinData.propId);
                  setBtnBuyFilter(false);
               }
               else
               {
                  m_isWear = SoulSkinModule.getInstance().checkSoulIsWear(this._skinData);
                  if(SoulSkinControl.getInstance().getGroupSelectIndex() > 1)
                  {
                     m_mcSelect.visible = this.m_index == SoulSkinControl.getInstance().getGroupSelectIndex();
                  }
                  else
                  {
                     m_mcSelect.visible = m_isWear;
                  }
                  if(m_mcSelect.visible)
                  {
                     SoulSkinControl.getInstance().setDefaultSkinData(this._skinData);
                  }
                  setBtnBuyFilter(this._skinData.isDefault);
                  this.m_btnBuy.visible = this._skinData.isDefault || !m_isWear && !_loc11_;
                  this.m_btnWear.visible = _loc11_ && !m_isWear;
                  this.m_btnOut.visible = m_isWear && !this._skinData.isDefault;
               }
               m_mcUsing.visible = m_isWear;
               m_mcOwn.visible = !m_isWear && _loc11_;
               if(_skinData.tage)
               {
                  m_mcSkinTage.visible = true;
                  m_mcSkinTage.gotoAndStop(_skinData.tage);
               }
         }
      }
      
      private function setBtnBuyFilter(param1:Boolean) : void
      {
         m_btnBuy.visible = true;
         if(param1)
         {
            m_btnBuy.filters = ColorTool.FILTER_GREY_COLOR;
            m_btnBuy.mouseEnabled = false;
         }
         else
         {
            m_btnBuy.filters = null;
            m_btnBuy.mouseEnabled = true;
         }
      }
      
      private function resetView() : void
      {
         m_content.visible = false;
      }
      
      public function set select(param1:Boolean) : void
      {
      }
      
      public function addAllListener() : void
      {
         m_btnPreview.addEventListener("click",onPreviewClick);
         m_btnBuy.addEventListener("click",onBuyClick);
         m_btnOut.addEventListener("click",onOutClick);
         m_btnWear.addEventListener("click",onWearClick);
      }
      
      public function removeAllListener() : void
      {
         m_btnPreview.removeEventListener("click",onPreviewClick);
         m_btnBuy.removeEventListener("click",onBuyClick);
         m_btnOut.removeEventListener("click",onOutClick);
         m_btnWear.removeEventListener("click",onWearClick);
      }
      
      private function onSelectItem(param1:MouseEvent) : void
      {
      }
      
      private function onPreviewClick(param1:MouseEvent) : void
      {
         switch(m_pageIndex - 1)
         {
            case 0:
               SoulSkinControl.getInstance().previewSoulSkin(this._skinData);
               break;
            case 1:
               SoulSkinModule.LeftFootResId = int(this._skinData[0]["LeftFootResId"]);
               SoulSkinModule.RightFootResId = int(this._skinData[0]["RightFootResId"]);
               SoulSkinModule.footPointX = int(this._skinData[0]["PointX"]);
               SoulSkinControl.getInstance().previewDIY();
               break;
            case 2:
               SoulSkinModule.soulSpecialAct = int(this._skinData[0]["SoulId"]);
               SoulSkinModule.actId = int(this._skinData[0]["ActId"]);
               SoulSkinControl.getInstance().previewDIY();
               break;
            case 3:
               SoulSkinControl.getInstance().previewSoulWater(int(_skinData["Id"]),int(_skinData["ResId"]));
               break;
            case 4:
               SoulSkinControl.getInstance().previewSoulHalo(int(_skinData["ResId"]));
               break;
            case 5:
            case 6:
         }
         if(SoulSkinControl.getInstance().checkGroupSoulSkin())
         {
            SoulSkinControl.getInstance().setGroupSelectIndex(this.m_index);
         }
         m_mcSelect.visible = true;
      }
      
      public function clearSelect() : void
      {
         m_mcSelect.visible = false;
      }
      
      private function onBuyClick(param1:MouseEvent) : void
      {
         var _loc3_:MallData = null;
         var _loc5_:int = 0;
         switch(m_pageIndex - 1)
         {
            case 0:
               _loc3_ = MallDataControl.getInstance().getMallDataById(this._skinData.propId);
               break;
            case 1:
               _loc3_ = MallDataControl.getInstance().getMallDataById(this._skinData[0]["ItemId"]);
               break;
            case 2:
               SoulSkinModule.soulSpecialAct = int(this._skinData[0]["SoulId"]);
               SoulSkinModule.actId = int(this._skinData[0]["ActId"]);
               _loc3_ = MallDataControl.getInstance().getMallDataById(this._skinData[0]["ItemId"]);
               break;
            case 3:
            case 4:
               _loc3_ = MallDataControl.getInstance().getMallDataById(this._skinData["ItemId"]);
               break;
            case 5:
            case 6:
         }
         if(_loc3_ == null)
         {
            PromptControl.getInstance().autoDestroyText("商品不存在");
            return;
         }
         var _loc2_:Array = _loc3_.specialParam;
         var _loc4_:Array = SoulSkinControl.getInstance().m_limitHaloList;
         _loc5_ = 0;
         while(_loc5_ < _loc4_.length)
         {
            if(_loc4_[_loc5_][0] == _loc3_.index && _loc4_[_loc5_][1] >= _loc2_[1])
            {
               PromptControl.getInstance().autoDestroyText("该商品仅限购买" + _loc2_[1] + "次");
               return;
            }
            _loc5_++;
         }
         var _loc6_:PropBaseData = _loc3_.prop;
         ShopControl.getInstance().openBuyWindow(_loc6_,2,0,_loc3_,true);
      }
      
      private function onOutClick(param1:MouseEvent) : void
      {
         switch(m_pageIndex - 1)
         {
            case 0:
               Send.sendUnEquipSoulSkin(SoulSkinControl.getInstance().soulID);
               break;
            case 1:
               Send.sendUpdateDiyItem(SoulSkinControl.getInstance().soulID,1,"");
               break;
            case 2:
               if(this._skinData[0]["ChangeActId"] && this._skinData[0]["ChangeActId"].length > 0)
               {
                  Send.sendUpdateDiyItem(SoulSkinControl.getInstance().soulID,102,"");
               }
               else
               {
                  Send.sendUpdateDiyItem(SoulSkinControl.getInstance().soulID,2,"");
               }
               break;
            case 3:
               Send.sendUpdateDiyItem(SoulSkinControl.getInstance().soulID,4,"");
               break;
            case 4:
               Send.sendUpdateDiyItem(SoulSkinControl.getInstance().soulID,3,"",0);
               break;
            case 5:
            case 6:
         }
      }
      
      private function onWearClick(param1:MouseEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         switch(m_pageIndex - 1)
         {
            case 0:
               if(SoulModel.getInstance().curShowSoul.ball.soulSkinItem > 0)
               {
                  Send.sendUnEquipSoulSkin(SoulSkinControl.getInstance().soulID);
               }
               Send.sendEquipSoulSkin(SoulSkinControl.getInstance().soulID,this._skinData.uid);
               break;
            case 1:
               Send.sendUpdateDiyItem(SoulSkinControl.getInstance().soulID,1,this._skinData[1]);
               break;
            case 2:
               _loc2_ = int(SoulModel.getInstance().curShowSoul.ball.id);
               _loc3_ = int(this._skinData[0]["SoulId"]);
               if(SoulModel.getInstance().curShowSoul.ball.id == int(this._skinData[0]["SoulId"]))
               {
                  if(this._skinData[0]["ChangeActId"] && this._skinData[0]["ChangeActId"].length > 0)
                  {
                     Send.sendUpdateDiyItem(SoulSkinControl.getInstance().soulID,102,this._skinData[1]);
                  }
                  else
                  {
                     Send.sendUpdateDiyItem(SoulSkinControl.getInstance().soulID,2,this._skinData[1]);
                  }
               }
               else
               {
                  PromptControl.getInstance().autoDestroyText("该动作无法穿在该武魂身上");
               }
               break;
            case 3:
               Send.sendUpdateDiyItem(SoulSkinControl.getInstance().soulID,4,this._skinData.specId);
               break;
            case 4:
               if(!this.m_active)
               {
                  PromptControl.getInstance().autoDestroyText("该个性光环尚未获得");
                  return;
               }
               Send.sendUpdateDiyItem(SoulSkinControl.getInstance().soulID,3,"",int(this._skinData["Id"]));
               break;
            case 5:
            case 6:
         }
      }
   }
}

