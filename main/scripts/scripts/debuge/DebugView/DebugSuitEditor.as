package debuge.DebugView
{
   import cfg.GlobalResource;
   import data.PlayerData;
   import data.equip.ActSuitData;
   import data.equip.SuitDataControl;
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   import flash.system.System;
   import flash.utils.Dictionary;
   import func.fashionRoom.FashionShow;
   import ui.base.XyTextButton;
   import ui.base.XyTextInput;
   import ui.prompt.PromptControl;
   import wx.component.Label;
   import wx.component.Panel;
   
   public class DebugSuitEditor extends Panel
   {
      
      private var m_object:Object = {"partTypeId":0};
      
      private var m_actionDataTextInputDic:Dictionary = new Dictionary();
      
      private var m_actionDatakeysArr:Array = ["id","fNum","witdh","x","y","dIval","cName","hiddenParts"];
      
      private var m_actionDatakeyToValueDic:Object = {
         "id":{
            "name":"m_id",
            "type":"int",
            "skip":false
         },
         "fNum":{
            "name":"m_fNum",
            "type":"int",
            "skip":false
         },
         "witdh":{
            "name":"m_width",
            "type":"int",
            "skip":false
         },
         "x":{
            "name":"m_x",
            "type":"int",
            "skip":false
         },
         "y":{
            "name":"m_y",
            "type":"int",
            "skip":false
         },
         "dIval":{
            "name":"m_dIval",
            "type":"arr",
            "skip":false
         },
         "cName":{
            "name":"m_cName",
            "type":"str",
            "skip":false
         },
         "hiddenParts":{
            "name":"hiddenParts",
            "type":"arr",
            "skip":false
         }
      };
      
      private var m_actionDataPanel:Panel;
      
      public function DebugSuitEditor()
      {
         var _loc5_:int = 0;
         var _loc1_:XyTextButton = null;
         var _loc3_:XyTextButton = null;
         super();
         var _loc4_:int = 30;
         var _loc2_:Array = ["头部","脸部","上衣","裤子","翅膀","武器","鞋子","背景","头部x10","上衣x10","上衣x100","裤子x10","翅膀x10","武器x10"];
         _loc5_ = 0;
         while(_loc5_ < _loc2_.length)
         {
            _loc1_ = new XyTextButton();
            _loc1_.labelText = _loc5_ + "_" + _loc2_[_loc5_];
            _loc1_.x = 10;
            _loc1_.y = _loc4_;
            _loc1_.addEventListener("click",onBtnActionDataClicked);
            addChild(_loc1_);
            _loc5_++;
            _loc3_ = new XyTextButton();
            _loc3_.labelText = _loc5_ + "_" + _loc2_[_loc5_];
            _loc3_.x = 30 + _loc1_.width;
            _loc3_.y = _loc4_;
            _loc3_.addEventListener("click",onBtnActionDataClicked);
            addChild(_loc3_);
            _loc4_ += 30;
            _loc5_++;
         }
         createActionDataPanel();
      }
      
      private static function showPanel(param1:DisplayObject, param2:Boolean = false) : void
      {
         var _loc3_:int = param1.parent.getChildIndex(param1);
         if(_loc3_ != param1.parent.numChildren - 1)
         {
            param1.parent.setChildIndex(param1,param1.parent.numChildren - 1);
            param1.visible = true;
         }
         else if(param2 == false)
         {
            param1.visible = !param1.visible;
         }
         else
         {
            param1.visible = true;
         }
      }
      
      private function createActionDataPanel() : void
      {
         m_actionDataPanel = createPanel(-200,-100,200,300);
         var _loc1_:int = createLabelAndButtons(m_actionDataPanel,m_actionDatakeysArr,m_actionDataTextInputDic);
         var _loc2_:XyTextButton = new XyTextButton();
         _loc2_.labelText = "提交";
         _loc2_.addEventListener("click",onBtnActionDataSubmitClicked);
         m_actionDataPanel.addChild(_loc2_);
         setCtrlsPos(m_actionDataPanel,[_loc2_],_loc1_);
      }
      
      private function onBtnActionDataClicked(param1:MouseEvent) : void
      {
         m_object.partTypeId = int((param1.target as XyTextButton).labelText.split("_")[0]);
         showPanel(m_actionDataPanel,true);
         onBtnActionDataReadClicked(null);
      }
      
      private function getActionSuitData(param1:int) : ActSuitData
      {
         var _loc2_:ActSuitData = null;
         var _loc3_:PlayerData = FashionShow.s_instance.playerData;
         switch(param1)
         {
            case 0:
               _loc2_ = SuitDataControl.getInstance().getData(_loc3_.suitHeadId,7,_loc3_.sex);
               break;
            case 1:
               _loc2_ = SuitDataControl.getInstance().getData(_loc3_.suiteFace,20,_loc3_.sex);
               break;
            case 2:
               _loc2_ = SuitDataControl.getInstance().getData(_loc3_.suitSoulId,8,_loc3_.sex);
               break;
            case 3:
               _loc2_ = SuitDataControl.getInstance().getData(_loc3_.suiteTrousers,21,_loc3_.sex);
               break;
            case 4:
               _loc2_ = SuitDataControl.getInstance().getData(_loc3_.suitBackId,10,_loc3_.sex);
               break;
            case 5:
               _loc2_ = SuitDataControl.getInstance().getData(_loc3_.suitWeaponId,9,_loc3_.sex);
               break;
            case 6:
               _loc2_ = SuitDataControl.getInstance().getData(_loc3_.suiteShoes,22,_loc3_.sex);
               break;
            case 7:
               _loc2_ = SuitDataControl.getInstance().getData(_loc3_.suiteBackground,23,_loc3_.sex);
               break;
            case 8:
               _loc2_ = SuitDataControl.getInstance().getData(_loc3_.suitHeadId * 10,25,_loc3_.sex);
               break;
            case 9:
               _loc2_ = SuitDataControl.getInstance().getData(_loc3_.suitSoulId * 10,26,_loc3_.sex);
               break;
            case 10:
               _loc2_ = SuitDataControl.getInstance().getData(_loc3_.suitSoulId * 100,28,_loc3_.sex);
               break;
            case 11:
               _loc2_ = SuitDataControl.getInstance().getData(_loc3_.suiteTrousers * 10,29,_loc3_.sex);
               break;
            case 12:
               _loc2_ = SuitDataControl.getInstance().getData(_loc3_.suitBackId * 10,27,_loc3_.sex);
               break;
            case 13:
               _loc2_ = SuitDataControl.getInstance().getData(_loc3_.suitWeaponId * 10,21,_loc3_.sex);
         }
         return _loc2_;
      }
      
      private function onBtnActionDataSubmitClicked(param1:MouseEvent) : void
      {
         var _loc2_:ActSuitData = getActionSuitData(m_object.partTypeId);
         var _loc3_:String = writeData(m_actionDataTextInputDic,m_actionDatakeysArr,m_actionDatakeyToValueDic,_loc2_);
         _loc3_ = getXmlStr(m_actionDataTextInputDic,m_actionDatakeysArr,m_actionDatakeyToValueDic);
         System.setClipboard(_loc3_);
      }
      
      private function onBtnActionDataReadClicked(param1:MouseEvent) : void
      {
         var _loc2_:ActSuitData = getActionSuitData(m_object.partTypeId);
         if(_loc2_ == null)
         {
            PromptControl.getInstance().autoDestroyText("该动作不存在！");
            return;
         }
         readData(m_actionDataTextInputDic,m_actionDatakeysArr,m_actionDatakeyToValueDic,_loc2_);
      }
      
      private function createPanel(param1:int = -200, param2:int = -100, param3:int = 200, param4:int = 400) : Panel
      {
         var _loc6_:Panel = new Panel();
         _loc6_.setActualSize(param3,param4);
         _loc6_.x = param1;
         _loc6_.y = param2;
         addChild(_loc6_);
         _loc6_.visible = false;
         var _loc5_:DisplayObject = GlobalResource.getDisplayObject(GlobalResource.TEXTAREA);
         if(_loc5_)
         {
            _loc5_.y = 20;
            _loc5_.width = param3;
            _loc5_.height = param4;
            _loc6_.addChild(_loc5_);
         }
         return _loc6_;
      }
      
      private function createLabelAndButtons(param1:Panel, param2:Array, param3:Dictionary, param4:int = 20, param5:int = 50) : int
      {
         var _loc9_:Label = null;
         var _loc6_:XyTextInput = null;
         var _loc8_:int = 0;
         var _loc7_:int = 5;
         _loc8_ = 0;
         while(_loc8_ < param2.length)
         {
            _loc9_ = new Label();
            _loc9_.fontColor = 0;
            _loc9_.text = param2[_loc8_] + "：";
            _loc9_.x = _loc7_;
            _loc9_.y = param4;
            _loc9_.setActualSize(param5,20);
            param1.addChild(_loc9_);
            _loc6_ = new XyTextInput();
            _loc6_.fontColor = 16777215;
            _loc6_.setActualSize(140,20);
            _loc6_.x = _loc7_ + _loc9_.width;
            _loc6_.y = param4;
            param1.addChild(_loc6_);
            param3[param2[_loc8_]] = _loc6_;
            param4 += 20;
            _loc8_++;
         }
         return param4;
      }
      
      private function readData(param1:Dictionary, param2:Array, param3:Object, param4:Object) : void
      {
         var _loc5_:XyTextInput = null;
         var _loc6_:Object = null;
         var _loc7_:int = 0;
         _loc7_ = 0;
         while(_loc7_ < param2.length)
         {
            _loc5_ = param1[param2[_loc7_]];
            _loc6_ = param3[param2[_loc7_]];
            if(_loc6_.type == "arr")
            {
               _loc5_.text = String(param4[_loc6_.name]);
            }
            else if(_loc6_.type == "tbl")
            {
               _loc5_.text = param4[_loc6_.name];
            }
            else if(_loc6_.type == "str")
            {
               _loc5_.text = param4[_loc6_.name];
            }
            else if(_loc6_.type == "int")
            {
               _loc5_.text = String(param4[_loc6_.name]);
            }
            else if(_loc6_.type == "spe")
            {
               if(_loc6_.name == "hitTestOffset")
               {
                  _loc5_.text = param4.x + "," + param4.y + "," + param4.z;
               }
               else if(_loc6_.name == "hitTestRange")
               {
                  _loc5_.text = param4.rangeX + "," + param4.rangeY + "," + param4.rangeZ + "," + param4.rangeR;
               }
               else if(_loc6_.name == "speedXYZ")
               {
                  _loc5_.text = param4.speedX + "," + param4.speedY + "," + param4.speedZ;
               }
               else if(_loc6_.name == "placeOffset")
               {
                  _loc5_.text = param4.placeX + "," + param4.placeY + "," + param4.placeZ;
               }
            }
            _loc7_++;
         }
      }
      
      private function writeData(param1:Dictionary, param2:Array, param3:Object, param4:Object) : String
      {
         var _loc5_:XyTextInput = null;
         var _loc7_:Object = null;
         var _loc10_:int = 0;
         var _loc9_:Array = null;
         var _loc8_:Array = null;
         var _loc6_:Array = null;
         var _loc11_:Array = null;
         var _loc12_:String = "<action";
         _loc10_ = 0;
         while(_loc10_ < param2.length)
         {
            _loc5_ = param1[param2[_loc10_]];
            switch((_loc7_ = param3[param2[_loc10_]]).type)
            {
               case "arr":
                  param4[_loc7_.name] = ToNumberArray(_loc5_.text);
                  break;
               case "tbl":
                  param4[_loc7_.name] = ToNumberTable(_loc5_.text);
                  break;
               case "int":
                  param4[_loc7_.name] = int(_loc5_.text);
                  break;
               case "str":
                  param4[_loc7_.name] = _loc5_.text;
                  break;
               case "spe":
                  if(_loc7_.name == "hitTestOffset")
                  {
                     _loc9_ = ToNumberArray(_loc5_.text);
                     param4.x = _loc9_[0];
                     param4.y = _loc9_[1];
                     param4.z = _loc9_[2];
                  }
                  else if(_loc7_.name == "hitTestRange")
                  {
                     _loc8_ = ToNumberArray(_loc5_.text);
                     param4.rangeX = _loc8_[0];
                     param4.rangeY = _loc8_[1];
                     param4.rangeZ = _loc8_[2];
                     param4.rangeR = _loc8_[3];
                  }
                  else if(_loc7_.name == "speedXYZ")
                  {
                     _loc6_ = ToNumberArray(_loc5_.text);
                     param4.speedX = _loc6_[0];
                     param4.speedY = _loc6_[1];
                     param4.speedZ = _loc6_[2];
                  }
                  else if(_loc7_.name == "placeOffset")
                  {
                     _loc11_ = ToNumberArray(_loc5_.text);
                     param4.placeX = _loc11_[0];
                     param4.placeY = _loc11_[1];
                     param4.placeZ = _loc11_[2];
                  }
            }
            if(_loc7_.skip == false)
            {
               _loc12_ = _loc12_ + " " + param2[_loc10_] + "=" + "\"" + _loc5_.text + "\"";
            }
            _loc10_++;
         }
         return _loc12_ + "/>";
      }
      
      private function getXmlStr(param1:Dictionary, param2:Array, param3:Object) : String
      {
         var _loc4_:XyTextInput = null;
         var _loc5_:Object = null;
         var _loc6_:int = 0;
         var _loc8_:String = null;
         var _loc7_:String = "<action";
         _loc6_ = 0;
         while(_loc6_ < param2.length)
         {
            _loc4_ = param1[param2[_loc6_]];
            _loc5_ = param3[param2[_loc6_]];
            if(_loc5_.skip == false)
            {
               _loc8_ = _loc4_.text;
               if(param2[_loc6_] == "x" || param2[_loc6_] == "y")
               {
                  _loc8_ = String(parseInt(_loc4_.text,10) - 30);
               }
               _loc7_ = _loc7_ + " " + param2[_loc6_] + "=" + "\"" + _loc8_ + "\"";
            }
            _loc6_++;
         }
         return _loc7_ + "/>";
      }
      
      private function setCtrlsPos(param1:DisplayObject, param2:Array, param3:int) : void
      {
         var _loc6_:int = 0;
         var _loc5_:int = param1.width / param2.length;
         var _loc4_:int = 0;
         _loc6_ = 0;
         while(_loc6_ < param2.length)
         {
            param2[_loc6_].x = (_loc5_ - param2[_loc6_].width) / 2 + _loc4_;
            param2[_loc6_].y = param3;
            _loc4_ += _loc5_;
            _loc6_++;
         }
      }
      
      private function ToNumberArray(param1:String, param2:String = ",") : Array
      {
         var _loc4_:Array = param1.split(param2);
         var _loc3_:Array = [];
         var _loc5_:int = 0;
         while(_loc5_ < _loc4_.length)
         {
            _loc3_.push(Number(_loc4_[_loc5_]));
            _loc5_++;
         }
         return _loc3_;
      }
      
      private function ToNumberTable(param1:String) : Array
      {
         var _loc3_:Array = null;
         var _loc2_:Array = null;
         var _loc5_:int = 0;
         var _loc7_:Array = param1.split(";");
         var _loc6_:Array = [];
         var _loc4_:int = 0;
         while(_loc4_ < _loc7_.length)
         {
            _loc3_ = _loc7_[_loc4_].toString().split(",");
            _loc2_ = [];
            _loc5_ = 0;
            while(_loc5_ < _loc3_.length)
            {
               _loc2_.push(Number(_loc3_[_loc5_]));
               _loc5_++;
            }
            _loc6_.push(_loc2_);
            _loc4_++;
         }
         return _loc6_;
      }
   }
}

