import mongoose from 'mongoose';
const userSchema=new mongoose.Schema({name:{type:String,required:true,trim:true},phone:{type:String,required:true,trim:true},email:{type:String,required:true,lowercase:true,trim:true},password:{type:String,required:true,select:false},role:{type:String,enum:['customer','mechanic','admin'],default:'customer'},specialization:{type:String,default:''},isVerified:{type:Boolean,default:false},isActive:{type:Boolean,default:true}},{timestamps:true});
userSchema.index({email:1},{unique:true}); userSchema.index({phone:1},{unique:true});
export default mongoose.model('User',userSchema);
